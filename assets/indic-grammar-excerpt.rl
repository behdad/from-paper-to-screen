c = (C | Ra);			# is_consonant
z = ZWJ|ZWNJ;			# is_joiner
reph = (Ra H | Repha);		# possible reph

cn = c.ZWJ?.n?;

consonant_syllable =	(Repha|CS)? cn complex_syllable_tail;
