# Short checks for cards whose forged runs are too long for some relays (#5918)

Each file holds checks to paste at the end of a card's `checks`. Every request stays under 4,000 characters. In the
four `signer-quorum` cards they replace `forged` and `forged-refused`, which need up to 6,200.

The payment runs use a helper of about 125 bytes: it passes its call data to the vault, reverts if the vault does, and
returns the stranger's token balance. Two vaults list no token at the block. There `list-short` shows that the forged
listing is accepted, and `forged-short` starts from the storage that listing writes (read on a fork).

`thresholdverifier-1f5bd767` and `custodyregistry-0c526f7f`: each file replaces the card's `forged` check with the same calls through a small
helper. The result is identical.
