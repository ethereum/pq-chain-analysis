# Sent back by the final reader

The refuter objected to the removal: the initializer flag is zero and both initializers succeed from an arbitrary caller at the block, so anyone can set the factory and cap and make the signer-rotation path live; and the factory's live governor can call upgradeProductImplementationsTo_ to point back at this implementation, so retired is not permanent. The fresh author should write the migration notice the refuter's checks support, stating the dormancy and the reopening conditions.

# The refuter's objections

- disproof: the address is dormant, not closed — its initializer flag is 0 and __MappingToken_init and __MappingToken_init_unchained both succeed from an arbitrary caller at the block, so anyone can set factory and cap and make the signer-rotation path live; the row should stay a migration notice stating the dormancy.
- disproof: 'retired' is not permanent — the factory's live governor 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c (no code, nonce 387) can call upgradeProductImplementationsTo_ to point productImplementations('MappingToken') back at this implementation.

# Parts the refuter says do not hold

- disproof: The reads are true at block 26,438,999 (12,601 bytes of code; factory, cap, totalSupply and DOMAIN_SEPARATOR zero; name and symbol empty; slot 51 zero; 0 ETH; receive reverts; the factory returns 0x68CcBFd2 now and this address at block 12,370,000), but the conclusion does not follow: the zero initializer flag means the initializer is still open, and both __MappingToken_init_unchained and __MappingToken_init succeed from an arbitrary caller at the block, so anyone can set factory, cap, name and DOMAIN_SEPARATOR and make receive()/permit() live here. The address is dormant, not closed, and the signer-rotation issue does reach it once initialized; the factory's live governor can also point productImplementations back at this implementation.
