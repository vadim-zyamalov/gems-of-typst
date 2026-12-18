bookly:
	utpm pkg install https://github.com/maucejo/bookly

diatypst:
	utpm pkg install https://github.com/skriptum/diatypst

numberingx:
	utpm pkg install -b typst-update https://github.com/vadim-zyamalov/typst-package-numerado

numerado:
	utpm pkg install -b main https://github.com/vadim-zyamalov/typst-package-numerado

pkg pkg:
	cd {{pkg}} && utpm prj link
