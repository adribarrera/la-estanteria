-- La Estantería: estructura de la base de datos y datos de prueba

-- El archivo está en UTF-8 así las tildes se importan bien aunque se elija otra codificación al importar
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS la_estanteria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE la_estanteria;

DROP TABLE IF EXISTS resenas;
DROP TABLE IF EXISTS libros;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    nombre_usuario VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    genero ENUM(
        'Ciencia ficción',
        'Fantasía',
        'Clásico',
        'Terror',
        'Misterio',
        'Romance',
        'Aventura',
        'Poesía'
    ) NOT NULL,
    anio_publicacion INT NOT NULL,
    estado ENUM('pendiente', 'leyendo', 'leido') NOT NULL DEFAULT 'pendiente',
    sinopsis TEXT NOT NULL,
    portada VARCHAR(255) NOT NULL DEFAULT 'default_portada.webp',
    audio VARCHAR(255) DEFAULT NULL,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE resenas (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    id_usuario INT NOT NULL,
    puntuacion TINYINT NOT NULL CHECK (puntuacion BETWEEN 1 AND 5),
    comentario TEXT NOT NULL,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_resenas_libro
        FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
        ON DELETE CASCADE,
    CONSTRAINT fk_resenas_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- INSERCIÓN DE USUARIOS DE PRUEBA (contraseña para todos: 123456)
INSERT INTO usuarios (nombre_completo, nombre_usuario, email, password_hash) VALUES
('Elena Gómez', 'elena_g', 'elena@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Marcos Ruiz', 'marcos_r', 'marcos@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Lucía Pérez', 'lucia_p', 'lucia@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Andrés Martín', 'andres_m', 'andres@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Carmen Vega', 'carmen_v', 'carmen@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Javier López', 'javier_l', 'javier@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG'),
('Sara Torres', 'sara_t', 'sara@laestanteria.es', '$2y$10$4MWD89h2S8GxTnwpp7VMq.47LCb2YZ7KLj/NslCtJ8/r1pAZp9pFG');

-- INSERCIÓN DE LIBROS (con audiolibros vinculados en Frankenstein y Orgullo y prejuicio)
INSERT INTO libros (titulo, autor, genero, anio_publicacion, estado, sinopsis, portada, audio) VALUES
('Dune', 'Frank Herbert', 'Ciencia ficción', 1965, 'leido', 'En el desértico planeta Arrakis, la única fuente de la especia más valiosa del universo, la familia Atreides recibe el gobierno del planeta en una trampa tendida por sus enemigos. Tras la traición, el joven Paul Atreides huye al desierto y encuentra refugio entre los fremen, el pueblo nativo, donde empieza a forjarse un destino que cambiará el imperio.', 'dune_portada.webp', NULL),
('El nombre del viento', 'Patrick Rothfuss', 'Fantasía', 2007, 'leyendo', 'Desde una posada perdida en un pueblo tranquilo, Kvothe, un hombre convertido en leyenda, decide contar por fin su verdadera historia. Su relato recorre su infancia en una compañía de artistas ambulantes, la tragedia que lo dejó solo y sus años en la Universidad, donde estudia arcanismo mientras busca respuestas sobre los misteriosos Chandrian.', 'nombre_viento_portada.webp', NULL),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Clásico', 1605, 'leido', 'Un hidalgo manchego, trastornado por la lectura de novelas de caballerías, decide convertirse en caballero andante y sale a los caminos junto a su fiel escudero Sancho Panza. Entre molinos que confunde con gigantes y aventuras disparatadas, la novela mezcla humor y reflexión sobre la realidad, la locura y los ideales.', 'don_quijote_portada.webp', NULL),
('Frankenstein', 'Mary Shelley', 'Terror', 1818, 'leyendo', 'El joven científico Victor Frankenstein consigue dar vida a un ser creado a partir de restos humanos, pero huye horrorizado de su propia obra. Abandonada y rechazada por todos, la criatura busca su lugar en el mundo, y el enfrentamiento entre creador y criatura desata una tragedia que los perseguirá hasta los confines del mundo.', 'frankenstein_portada.webp', 'audiolibro_frankenstein.mp3'),
('Orgullo y prejuicio', 'Jane Austen', 'Romance', 1813, 'pendiente', 'En la Inglaterra rural de principios del siglo XIX, Elizabeth Bennet, ingeniosa e independiente, choca una y otra vez con el orgulloso y reservado señor Darcy. Entre bailes, malentendidos y presiones familiares para casar a las cinco hermanas Bennet, ambos descubrirán que las primeras impresiones pueden engañar.', 'orgullo_prejuicio_portada.webp', 'audiolibroorgulloyprejuicio_muestra.mp3'),
('1984', 'George Orwell', 'Ciencia ficción', 1949, 'leido', 'Winston Smith trabaja en el Ministerio de la Verdad reescribiendo la historia para el Partido, en un Estado donde el Gran Hermano lo vigila todo. Cuando empieza a dudar del sistema y se enamora de Julia, descubre lo caro que se paga atreverse a pensar por uno mismo.', '1984_portada.webp', NULL),
('Cien años de soledad', 'Gabriel García Márquez', 'Fantasía', 1967, 'pendiente', 'La novela narra la historia de la familia Buendía a lo largo de siete generaciones en el pueblo de Macondo, desde su fundación hasta su final. En sus páginas lo extraordinario convive con lo cotidiano, y los nombres, las pasiones y los errores de la familia parecen repetirse una y otra vez.', 'cien_anos_soledad_portada.webp', NULL),
('El Hobbit', 'J.R.R. Tolkien', 'Fantasía', 1937, 'leyendo', 'Bilbo Bolsón, un hobbit amante de la tranquilidad y de su cómoda casa, se ve arrastrado por el mago Gandalf y trece enanos a una gran aventura. Su objetivo es recuperar el tesoro custodiado por el dragón Smaug en la Montaña Solitaria, y por el camino Bilbo descubrirá un valor que no sabía que tenía.', 'el_hobbit_portada.webp', NULL),
('Drácula', 'Bram Stoker', 'Terror', 1897, 'leido', 'El joven abogado Jonathan Harker viaja a Transilvania para cerrar la compra de una casa en Londres con el misterioso conde Drácula, y pronto descubre que es prisionero en su castillo. Cuando el conde llega a Inglaterra, el doctor Van Helsing y un pequeño grupo de amigos se unen para detenerlo. La historia se cuenta a través de diarios y cartas de los protagonistas.', 'dracula_portada.webp', NULL),
('El Principito', 'Antoine de Saint-Exupéry', 'Clásico', 1943, 'leido', 'Un aviador sufre una avería en pleno desierto del Sahara y allí conoce a un niño que dice venir de un pequeño asteroide. A medida que el principito le cuenta sus viajes por otros planetas y su relación con una rosa, el aviador recupera una forma de mirar el mundo que había olvidado al hacerse mayor.', 'principito_portada.webp', NULL),
('Estudio en escarlata', 'Arthur Conan Doyle', 'Misterio', 1887, 'pendiente', 'El doctor Watson vuelve herido de la guerra y acaba compartiendo piso en Baker Street con Sherlock Holmes, un detective tan brillante como excéntrico. Su primer caso juntos empieza con un cadáver en una casa vacía y una palabra escrita con sangre en la pared. Es la novela en la que aparecen por primera vez los dos personajes.', 'estudio_escarlata_portada.webp', NULL),
('La sombra del viento', 'Carlos Ruiz Zafón', 'Misterio', 2001, 'leyendo', 'En la Barcelona de la posguerra, Daniel Sempere visita con su padre el Cementerio de los Libros Olvidados y se lleva un ejemplar de una novela de Julián Carax. Al intentar saber más del autor descubre que alguien lleva años quemando todos sus libros, y la búsqueda le arrastra a una historia de amores prohibidos y secretos de familia.', 'sombra_viento_portada.webp', NULL),
('Fahrenheit 451', 'Ray Bradbury', 'Ciencia ficción', 1953, 'leido', 'En un futuro donde los libros están prohibidos, los bomberos no apagan incendios sino que queman cualquier obra que encuentren. Guy Montag es uno de ellos y nunca se ha cuestionado su trabajo, hasta que una joven vecina y una mujer que prefiere arder antes que separarse de sus libros le hacen preguntarse qué está destruyendo.', 'fahrenheit_451_portada.webp', NULL),
('El retrato de Dorian Gray', 'Oscar Wilde', 'Clásico', 1890, 'pendiente', 'Dorian Gray es un joven de belleza extraordinaria que, al ver el retrato que le ha pintado su amigo Basil, desea que sea el cuadro el que envejezca en su lugar. El deseo se cumple: Dorian se mantiene joven mientras se entrega a una vida cada vez más oscura, y es el retrato, escondido bajo llave, el que va mostrando cada una de sus faltas.', 'dorian_gray_portada.webp', NULL),
('La isla del tesoro', 'Robert Louis Stevenson', 'Aventura', 1883, 'pendiente', 'Jim Hawkins, hijo de los dueños de una posada, encuentra entre las cosas de un viejo marinero el mapa de una isla donde un pirata enterró su tesoro. Jim se embarca en la Hispaniola, pero parte de la tripulación son piratas a las órdenes del cocinero Long John Silver, que también quiere el botín.', 'isla_tesoro_portada.webp', NULL),
('Rimas y leyendas', 'Gustavo Adolfo Bécquer', 'Poesía', 1871, 'leyendo', 'Reúne los breves poemas de Bécquer sobre el amor, la poesía y el desengaño junto a sus leyendas en prosa, relatos de ambiente medieval y misterioso situados en lugares como Soria o Toledo. Es una de las obras más leídas del Romanticismo español y se publicó por primera vez tras la muerte del autor.', 'rimas_leyendas_portada.webp', NULL),
('El resplandor', 'Stephen King', 'Terror', 1977, 'pendiente', 'Jack Torrance, un escritor que intenta dejar el alcohol, acepta ser el vigilante de invierno del hotel Overlook, aislado en las montañas de Colorado, junto a su mujer Wendy y su hijo Danny. Danny tiene un don, el resplandor, que le permite ver lo que otros no ven. Cuando la nieve los deja incomunicados, el hotel empieza a empujar a Jack hacia la locura.', 'resplandor_portada.webp', NULL),
('It', 'Stephen King', 'Terror', 1986, 'pendiente', 'En el pueblo de Derry, siete niños marginados que se hacen llamar el Club de los Perdedores se enfrentan a una criatura que adopta la forma de sus peores miedos, casi siempre la de un payaso llamado Pennywise. Veintisiete años después, ya adultos, vuelven a Derry para cumplir la promesa de acabar con ella.', 'it_portada.webp', NULL),
('Carrie', 'Stephen King', 'Terror', 1974, 'pendiente', 'Carrie White es una adolescente tímida que sufre las burlas de sus compañeros de instituto y el fanatismo religioso de su madre. Poco a poco descubre que puede mover objetos con la mente. Una broma cruel en el baile de fin de curso desata toda su furia.', 'carrie_portada.webp', NULL),
('El exorcista', 'William Peter Blatty', 'Terror', 1971, 'pendiente', 'En Washington, Regan, una niña de doce años, empieza a comportarse de forma extraña y violenta sin que los médicos encuentren una explicación. Desesperada, su madre pide ayuda al padre Karras, un sacerdote que atraviesa una crisis de fe. Junto al veterano padre Merrin, se enfrentará a algo que pone a prueba todo lo que cree.', 'exorcista_portada.webp', NULL),
('La llamada de Cthulhu', 'H. P. Lovecraft', 'Terror', 1928, 'pendiente', 'A partir de las notas que deja su tío al morir, un joven reconstruye la historia de un culto secreto que adora a Cthulhu, una criatura antiquísima que duerme bajo el océano en la ciudad hundida de R''lyeh. Cuanto más descubre, más claro tiene que la humanidad no está preparada para conocer esa verdad.', 'llamada_cthulhu_portada.webp', NULL),
('El extraño caso del doctor Jekyll y míster Hyde', 'Robert Louis Stevenson', 'Terror', 1886, 'pendiente', 'En el Londres victoriano, el abogado Utterson investiga la extraña relación entre su amigo, el respetado doctor Jekyll, y el violento señor Hyde. Lo que descubre es que Jekyll ha creado una pócima capaz de separar la parte buena y la parte malvada de una misma persona.', 'jekyll_hyde_portada.webp', NULL),
('Otra vuelta de tuerca', 'Henry James', 'Terror', 1898, 'pendiente', 'Una joven institutriz se hace cargo de dos niños huérfanos, Miles y Flora, en una casa de campo inglesa. Pronto empieza a ver a dos antiguos empleados ya fallecidos y se convence de que quieren apoderarse de los niños. La novela nunca aclara si los fantasmas existen o están solo en su cabeza.', 'otra_vuelta_tuerca_portada.webp', NULL),
('La semilla del diablo', 'Ira Levin', 'Terror', 1967, 'pendiente', 'Rosemary y su marido Guy, un actor que busca su oportunidad, se mudan a un edificio antiguo de Nueva York. Cuando Rosemary se queda embarazada, sus vecinos ancianos muestran un interés obsesivo por ella y por el bebé. Ella empieza a sospechar que forman parte de una secta satánica.', 'semilla_diablo_portada.webp', NULL),
('Viaje al centro de la Tierra', 'Julio Verne', 'Aventura', 1864, 'pendiente', 'El profesor Lidenbrock descifra un antiguo manuscrito que explica cómo llegar al centro de la Tierra a través de un volcán de Islandia. Junto a su sobrino Axel y el guía Hans, desciende al interior del planeta y descubre un mundo subterráneo con mares, bosques y criaturas prehistóricas.', 'viaje_centro_tierra_portada.webp', NULL),
('Veinte mil leguas de viaje submarino', 'Julio Verne', 'Aventura', 1870, 'pendiente', 'El profesor Aronnax, su criado Conseil y el arponero Ned Land quedan atrapados a bordo del Nautilus, el submarino del misterioso capitán Nemo. Recorren los océanos del mundo y descubren maravillas submarinas mientras intentan averiguar quién es Nemo y cómo escapar.', 'veinte_mil_leguas_portada.webp', NULL),
('La vuelta al mundo en ochenta días', 'Julio Verne', 'Aventura', 1872, 'pendiente', 'El metódico caballero inglés Phileas Fogg apuesta veinte mil libras a que es capaz de dar la vuelta al mundo en ochenta días. Con su criado Passepartout viaja en trenes, barcos y hasta en elefante, perseguido por el inspector Fix, que lo confunde con un ladrón de bancos.', 'vuelta_mundo_ochenta_dias_portada.webp', NULL),
('Los tres mosqueteros', 'Alexandre Dumas', 'Aventura', 1844, 'pendiente', 'El joven D''Artagnan llega a París con el sueño de ser mosquetero del rey y acaba unido a Athos, Porthos y Aramis. Juntos se enfrentan a las intrigas del cardenal Richelieu y de la misteriosa Milady para proteger el honor de la reina.', 'tres_mosqueteros_portada.webp', NULL),
('El conde de Montecristo', 'Alexandre Dumas', 'Aventura', 1844, 'pendiente', 'Edmundo Dantès, un joven marinero, es encarcelado injustamente el día de su boda por culpa de unos rivales envidiosos. Tras años de prisión logra escapar, encuentra un tesoro escondido y regresa convertido en el rico conde de Montecristo para vengarse de quienes lo traicionaron.', 'conde_montecristo_portada.webp', NULL),
('Robinson Crusoe', 'Daniel Defoe', 'Aventura', 1719, 'pendiente', 'Tras un naufragio, Robinson Crusoe sobrevive solo durante años en una isla desierta. Aprende a construir su refugio, a cultivar y a cazar, hasta que un día conoce a un nativo al que llama Viernes y que se convierte en su compañero.', 'robinson_crusoe_portada.webp', NULL),
('Los viajes de Gulliver', 'Jonathan Swift', 'Aventura', 1726, 'pendiente', 'El médico de barco Lemuel Gulliver cuenta sus viajes a tierras extraordinarias, como Liliput, cuyos habitantes miden apenas unos centímetros, o Brobdingnag, un país de gigantes. Detrás de la aventura, Swift hace una sátira de la sociedad y la política de su tiempo.', 'viajes_gulliver_portada.webp', NULL),
('El último mohicano', 'James Fenimore Cooper', 'Aventura', 1826, 'pendiente', 'Durante la guerra entre franceses e ingleses en Norteamérica, el explorador Ojo de Halcón y sus amigos mohicanos Chingachgook y Uncas escoltan a las dos hijas de un coronel británico a través de los bosques. Por el camino deben protegerlas del hurón Magua, que busca venganza.', 'ultimo_mohicano_portada.webp', NULL),
('Las minas del rey Salomón', 'H. Rider Haggard', 'Aventura', 1885, 'pendiente', 'El cazador Allan Quatermain acepta guiar a sir Henry Curtis y al capitán Good por África en busca del hermano de sir Henry, desaparecido mientras buscaba las legendarias minas del rey Salomón. Cruzan desiertos y montañas hasta llegar a un reino oculto lleno de peligros.', 'minas_rey_salomon_portada.webp', NULL),
('Asesinato en el Orient Express', 'Agatha Christie', 'Misterio', 1934, 'pendiente', 'El detective belga Hércules Poirot viaja en el Orient Express cuando una tormenta de nieve deja el tren parado en mitad de los Balcanes. Esa noche aparece asesinado uno de los pasajeros, un estadounidense llamado Ratchett. Poirot tiene que encontrar al culpable entre los viajeros del vagón, y todos tienen una coartada aparentemente perfecta.', 'orient_express_portada.webp', NULL),
('Y no quedó ninguno', 'Agatha Christie', 'Misterio', 1939, 'pendiente', 'Diez desconocidos reciben una invitación para pasar unos días en una mansión de una isla frente a la costa inglesa, pero el anfitrión nunca aparece. Una grabación los acusa a todos de haber causado la muerte de alguien en el pasado. Aislados por el mal tiempo, empiezan a morir uno a uno siguiendo los versos de una canción infantil.', 'no_quedo_ninguno_portada.webp', NULL),
('El asesinato de Roger Ackroyd', 'Agatha Christie', 'Misterio', 1926, 'pendiente', 'En el tranquilo pueblo inglés de King''s Abbot, el rico Roger Ackroyd aparece asesinado en su despacho poco después de recibir una carta que podía revelar un secreto. Hércules Poirot, que se ha retirado allí a cultivar calabazas, decide investigar. Es famosa por tener uno de los finales más sorprendentes del género.', 'roger_ackroyd_portada.webp', NULL),
('El sabueso de los Baskerville', 'Arthur Conan Doyle', 'Misterio', 1902, 'pendiente', 'Sir Charles Baskerville aparece muerto en los páramos de Dartmoor con las huellas de un perro enorme junto al cuerpo, y una vieja leyenda familiar habla de un sabueso infernal. Sherlock Holmes y el doctor Watson investigan el caso para proteger al heredero, sir Henry, y averiguar si la maldición es real.', 'sabueso_baskerville_portada.webp', NULL),
('Los crímenes de la calle Morgue', 'Edgar Allan Poe', 'Misterio', 1841, 'pendiente', 'En París, una madre y su hija aparecen brutalmente asesinadas en un piso cerrado por dentro. La policía no encuentra ninguna explicación, pero Auguste Dupin resuelve el caso fijándose en detalles que a los demás se les escapan. Está considerado el primer relato policiaco moderno.', 'crimenes_calle_morgue_portada.webp', NULL),
('El halcón maltés', 'Dashiell Hammett', 'Misterio', 1930, 'pendiente', 'Tras el asesinato de su socio, el detective privado Sam Spade se ve envuelto en la búsqueda de una estatuilla con forma de halcón por la que varios personajes están dispuestos a todo. En un San Francisco lleno de mentiras y traiciones, Spade tendrá que decidir en quién puede confiar. Es uno de los grandes clásicos de la novela negra.', 'halcon_maltes_portada.webp', NULL),
('Rebeca', 'Daphne du Maurier', 'Misterio', 1938, 'pendiente', 'Una joven tímida se casa con el viudo Maxim de Winter y se muda a Manderley, su gran mansión en la costa inglesa. Allí todo recuerda a Rebeca, la primera esposa, y la inquietante ama de llaves, la señora Danvers, no deja de compararlas. Poco a poco descubre que la muerte de Rebeca esconde un secreto.', 'rebeca_portada.webp', NULL),
('El nombre de la rosa', 'Umberto Eco', 'Misterio', 1980, 'pendiente', 'En 1327, el fraile franciscano Guillermo de Baskerville y su joven novicio Adso de Melk llegan a una abadía del norte de Italia. Allí empiezan a aparecer monjes muertos en circunstancias extrañas, y todas las pistas llevan a un libro prohibido escondido en la laberíntica biblioteca del monasterio.', 'nombre_rosa_portada.webp', NULL),
('Jane Eyre', 'Charlotte Brontë', 'Romance', 1847, 'pendiente', 'Jane Eyre, una huérfana criada por una tía cruel y educada en un internado muy estricto, consigue trabajo como institutriz en la mansión de Thornfield Hall. Allí se enamora del señor Rochester, su enigmático patrón, pero la casa esconde un secreto que pone en peligro su felicidad. Es la historia de una mujer que no está dispuesta a renunciar a su independencia.', 'jane_eyre_portada.webp', NULL),
('Cumbres borrascosas', 'Emily Brontë', 'Romance', 1847, 'pendiente', 'En los páramos de Yorkshire, el señor Earnshaw adopta a Heathcliff, un niño huérfano que crece junto a su hija Catherine y acaba enamorándose de ella. Cuando Catherine decide casarse con otro, Heathcliff se marcha y regresa años después dispuesto a vengarse. Una historia de amor obsesivo que marca a dos generaciones.', 'cumbres_borrascosas_portada.webp', NULL),
('El amor en los tiempos del cólera', 'Gabriel García Márquez', 'Romance', 1985, 'pendiente', 'Florentino Ariza se enamora en su juventud de Fermina Daza, pero ella termina casándose con el doctor Juvenal Urbino. Durante más de cincuenta años, Florentino espera su oportunidad sin dejar de quererla. Una historia sobre la paciencia y el amor que no envejece, ambientada en una ciudad del Caribe colombiano.', 'amor_tiempos_colera_portada.webp', NULL),
('Romancero gitano', 'Federico García Lorca', 'Poesía', 1928, 'pendiente', 'Lorca recupera el romance tradicional para cantar a la Andalucía gitana en dieciocho poemas llenos de ritmo e imágenes. La luna, la noche, el amor y la muerte se repiten en unos versos que se han convertido en parte de la cultura popular. Es uno de los libros de poesía más leídos de la literatura española.', 'romancero_gitano_portada.webp', NULL),
('Campos de Castilla', 'Antonio Machado', 'Poesía', 1912, 'pendiente', 'Antonio Machado retrata los paisajes de Soria y de Castilla, con sus campos, sus ríos y sus pueblos. A través de ellos reflexiona sobre España, el paso del tiempo y su relación con esa tierra. Incluye poemas tan conocidos como los dedicados al río Duero.', 'campos_castilla_portada.webp', NULL);

-- INSERCIÓN DE RESEÑAS (vinculadas por id_usuario)
INSERT INTO resenas (id_libro, id_usuario, puntuacion, comentario) VALUES
(1, 1, 5, 'Obra maestra absoluta de la ciencia ficción. Imprescindible.'),
(2, 2, 4, 'La forma de narrar de Kvothe engancha desde la primera página. Se hace algo lento en la parte central, pero merece la pena.'),
(3, 3, 5, 'Mucho más divertido de lo que esperaba. Sancho Panza es uno de los mejores personajes que he leído nunca.'),
(4, 4, 4, 'Nada que ver con las películas: es una historia triste sobre la soledad y la responsabilidad. Muy recomendable.'),
(6, 5, 5, 'Inquietante y cada vez más actual. Al terminarlo no puedes dejar de pensar en él durante días.'),
(6, 6, 3, 'La idea es brillante, pero el ritmo de la última parte me resultó pesado.'),
(8, 7, 5, 'Perfecto para empezar con la fantasía. Tiene humor, aventura y un dragón inolvidable.');