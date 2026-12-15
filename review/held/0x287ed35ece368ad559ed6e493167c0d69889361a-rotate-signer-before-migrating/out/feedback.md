# Sent back by the final reader

The second refuter objected to the removal: the implementation's owner 0x570ae8d640c882f1320e5cade5bc8b6224188aef is live (nonce 110, no code) and an admin, and setDB and setBifrostAddr succeed from it, so the signer mapping can be set and registerUser returns true on this address; a dormant contract a live owner can restart stays a PQ-17 notice that states the dormancy. The fresh author should write that notice for this address, stating the dormancy and naming the proxy 0xab6af9a773f9cba6b15db625ac51daa2f1a894e7 as the address in use with its own row.

# The refuter's objections

- disproof: the implementation's owner 0x570ae8d640c882f1320e5cade5bc8b6224188aef is live (nonce 110, no code) and an admin (admins=1); setDB and setBifrostAddr both succeed from it, so slot 4 and signer mapping slot 5 can be set and registerUser then returns true on this address.
- disproof: a dormant contract a live owner can restart stays a notice that states the dormancy; this row should stay a PQ-17 notice stating the dormancy, not be removed, even though the proxy 0xab6af9... has its own row.

# Parts the refuter says do not hold

- disproof: The implementation's own owner 0x570ae8d640c882f1320e5cade5bc8b6224188aef is a live EOA (nonce 110, no code) and an admin on this address (admins(owner)=1). setDB and setBifrostAddr both succeed from the owner, setting slot 4 and signer mapping slot 5; with slot 4 set to the proxy's database and a signer entry set, registerUser returns true on this address itself. So the address is a dormant contract a live owner can restart, not an unused implementation; it stays a notice that states the dormancy. The proxy 0xab6af9... is separately in use and has its own row.
