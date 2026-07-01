#!/usr/bin/env bash

yq -P 'sort_keys(..) | (.. | select(type == "!!seq")) |= sort' "${1:--}"
