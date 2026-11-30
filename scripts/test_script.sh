#!/bin/bash
echo "Резервное копирование началось..."
tar -czf ~/backup_$(date +%Y%m%d).tar.gz ~/noc_lab
echo "Резервное копирование завершено"
