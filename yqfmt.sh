#!/usr/bin/env bash

yq 'sort_keys(..) | (.. | select(type == "!!seq")) |= sort | (.. | select(kind == "map" or kind == "seq")) style = ""' "${1:--}"
