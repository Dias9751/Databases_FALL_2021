/* RANK() OVER (
    [PARTITION BY partition_expression, ... ]
    ORDER BY sort_expression [ASC | DESC], ...
) */                                                /*ranks*/

CREATE TABLE ranks (
	c VARCHAR(10)
);

INSERT INTO ranks(c)
VALUES('A'),('A'),('B'),('B'),('B'),('C'),('E');

SELECT c FROM ranks;

SELECT c,
	RANK () OVER (
		ORDER BY c
	) rank_number
FROM ranks;
