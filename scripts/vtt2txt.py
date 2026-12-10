#!/usr/bin/env python3
"""Converte uma legenda em texto limpo com minutagem: blocos de ~20s, cada um começando
com [MM:SS] (ou [H:MM:SS]).

Aceita VTT (inclusive a automática do YouTube, com linhas repetidas) ou o JSON de
transcrição publicado pelo ai.engineer ([{"startMs": 14200, "text": "..."}]).

Uso: vtt2txt.py arquivo.vtt|arquivo.json [janela_em_segundos]
"""
import json
import re
import sys

TS = re.compile(r'(?:(\d+):)?(\d{2}):(\d{2})[.,](\d{3})\s+-->\s+')
TAG = re.compile(r'<[^>]+>')


def segundos(m):
    h = int(m.group(1) or 0)
    return h * 3600 + int(m.group(2)) * 60 + int(m.group(3))


def fmt(s):
    h, r = divmod(s, 3600)
    m, sec = divmod(r, 60)
    return f'[{h}:{m:02d}:{sec:02d}]' if h else f'[{m:02d}:{sec:02d}]'


def main():
    path = sys.argv[1]
    janela = int(sys.argv[2]) if len(sys.argv) > 2 else 20
    if path.endswith('.json'):
        dados = json.load(open(path, encoding='utf-8'))
        saida = [(d['startMs'] // 1000, re.sub(r'\s+', ' ', d['text']).strip()) for d in dados if d.get('text')]
        imprimir(saida, janela)
        return
    linhas = open(path, encoding='utf-8').read().splitlines()

    # (inicio_em_segundos, texto) sem repetir linhas que o YouTube duplica nos cues rolantes
    saida = []
    ultima = ''
    i = 0
    while i < len(linhas):
        m = TS.match(linhas[i])
        if not m:
            i += 1
            continue
        t = segundos(m)
        i += 1
        while i < len(linhas) and linhas[i] != '':
            txt = TAG.sub('', linhas[i]).replace('&nbsp;', ' ').replace('&amp;', '&')
            txt = re.sub(r'\s+', ' ', txt).strip()
            if txt and txt != ultima:
                saida.append((t, txt))
                ultima = txt
            i += 1

    imprimir(saida, janela)


def imprimir(saida, janela):
    blocos = []
    for t, txt in saida:
        if not blocos or t - blocos[-1][0] >= janela:
            blocos.append([t, [txt]])
        else:
            blocos[-1][1].append(txt)
    for t, partes in blocos:
        print(f'{fmt(t)} {" ".join(partes)}')


if __name__ == '__main__':
    main()
