# FirmasBBVACasaReal — AIR signature-capture kiosk

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

An ActionScript 3 / Adobe AIR interactive kiosk for a Casa Real signature book: a video (`data/libro.mov`) is played on screen and a visitor can draw two handwritten signatures over it with the mouse; both strokes are then exported as PNG files. The repository includes the AS3 source class, the Flash authoring file, the published SWF, the AIR application descriptor, the `as3corelib` helper library and two unpackaged/packaged builds (`dev/Firmas.app`, `release/Firmas.app`), plus a few reference frames in `docs/`.

For security reasons, some parts of the project may have been edited or removed. The AIR package signatures (which embed an X.509 certificate) and a redundant archived copy of the signed package were excluded; third-party vendor notices and headers were preserved. Some client media may still carry its original embedded metadata.

## Requirements / How to run

- ActionScript 3 targeting Adobe AIR 19.0 (`dev/Firmas-app.xml` declares the `http://ns.adobe.com/air/application/19.0` namespace).
- Adobe Flash Professional (or a compatible FLA publisher) to edit/rebuild `dev/Firmas.fla`; the published `dev/Firmas.swf` is included.
- `dev/as3corelib.swc` (`com.adobe.images.PNGEncoder`) for encoding the signature bitmaps.
- Windows: `dev/Firmas.app/Firmas.exe` or `release/Firmas.app/Firmas.exe` runs with the bundled Adobe AIR runtime in `Adobe AIR/Versions/1.0/`; keep `data/libro.mov` next to the SWF/EXE.
- Controls: click or Space to play the video and advance the signature states, Backspace to reset a stroke or restart, Esc to exit. The app writes `firmas/Firma1.png` and `firmas/Firma2.png` next to the application, so the output folder must be writable.
- `docs/` contains reference frames extracted from the source video; they are not required at runtime.

## Excluded files

- `dev/Firmas.app/META-INF/signatures.xml` — AIR package signature containing an X.509 certificate.
- `release/Firmas.app/META-INF/signatures.xml` — same signature in the release build.
- `release/Firmas.app.rar` — redundant ~19 MB archive that bundles the same signed package; the runtime and app are already present as unpacked folders.

No keygens, cracks, serials, private-key files or plain-text passwords were found. The WebKit/LGPL notices shipped with the Adobe AIR runtime are kept unchanged.

## Release assets

No Release asset is needed: no single file in this repository reaches the 100 MB GitHub limit (the largest file is about 20 MB). All multimedia below that threshold is kept in place.

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for any errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

## License

Creative Commons Attribution-NonCommercial 4.0 International. See `LICENSE`.

---

# FirmasBBVACasaReal — quiosco de firmas en AIR

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Un quiosco interactivo en ActionScript 3 / Adobe AIR para el libro de firmas de Casa Real: se reproduce un vídeo (`data/libro.mov`) y el visitante puede dibujar dos firmas manuscritas sobre él con el ratón; ambos trazos se exportan como archivos PNG. Se incluyen la clase fuente en AS3, el archivo de autoría de Flash, el SWF publicado, el descriptor de la aplicación AIR, la librería auxiliar `as3corelib` y dos compilaciones descomprimidas/empaquetadas (`dev/Firmas.app`, `release/Firmas.app`), además de algunos fotogramas de referencia en `docs/`.

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. Se excluyeron las firmas del paquete AIR (que contienen un certificado X.509) y una copia redundante empaquetada del mismo paquete firmado; se conservaron los avisos y cabeceras de terceros. Algunos recursos del cliente pueden conservar sus metadatos originales incrustados.

## Requisitos / Cómo ejecutar

- ActionScript 3 dirigido a Adobe AIR 19.0 (`dev/Firmas-app.xml` declara el espacio de nombres `http://ns.adobe.com/air/application/19.0`).
- Adobe Flash Professional (o un publicador FLA compatible) para editar/reconstruir `dev/Firmas.fla`; se incluye el `dev/Firmas.swf` publicado.
- `dev/as3corelib.swc` (`com.adobe.images.PNGEncoder`) para codificar los mapas de bits de las firmas.
- Windows: `dev/Firmas.app/Firmas.exe` o `release/Firmas.app/Firmas.exe` se ejecuta con el runtime de Adobe AIR incluido en `Adobe AIR/Versions/1.0/`; mantén `data/libro.mov` junto al SWF/EXE.
- Controles: clic o Espacio para reproducir el vídeo y avanzar entre los estados de firma, Retroceso para borrar un trazo o reiniciar, Esc para salir. La aplicación escribe `firmas/Firma1.png` y `firmas/Firma2.png` junto a la aplicación, por lo que la carpeta de salida debe ser escribible.
- `docs/` contiene fotogramas de referencia extraídos del vídeo original; no son necesarios en tiempo de ejecución.

## Archivos excluidos

- `dev/Firmas.app/META-INF/signatures.xml` — firma del paquete AIR que contiene un certificado X.509.
- `release/Firmas.app/META-INF/signatures.xml` — la misma firma en la compilación de release.
- `release/Firmas.app.rar` — archivo redundante de ~19 MB que incluye el mismo paquete firmado; el runtime y la aplicación ya están presentes como carpetas descomprimidas.

No se encontraron keygens, cracks, números de serie, archivos de clave privada ni contraseñas en texto plano. Los avisos WebKit/LGPL incluidos con el runtime de Adobe AIR se conservan sin cambios.

## Recursos de Release

No se necesita ningún recurso de Release: ningún archivo individual de este repositorio alcanza el límite de 100 MB de GitHub (el más grande tiene unos 20 MB). Todo el multimedia por debajo de ese umbral se conserva en su lugar.

## Aviso

El software se proporciona «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad alguna por los errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

## Licencia

Creative Commons Attribution-NonCommercial 4.0 International. Consulta el archivo `LICENSE`.
