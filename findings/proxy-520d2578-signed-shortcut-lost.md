---
id: proxy-520d2578-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose relayed USDC transfers here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner sends and the plain transfer pays it nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x520d257881e7941954bd2f44c01c8ff3ac64086e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to send USDC with their own transfer call, not a signed relay, before their accounts take real
  code.
evidence_level: source
checks:
- id: used
  tx: '0xa7978548b72698103f2b64aa3e2cf9a2d3f9e50bde3b75a91c085f218a6b7e4b'
  to: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  ok: true
  says: the owner relayed a batch of two paid transfers signed by two users, and it succeeded (April 2024)
  for:
  - evidence-3
  - what
- id: newer-tx
  tx: '0xa5a35704c723c9b8bed5a27bf7633049235b380aeb3117f6821f2f23edff5b5b'
  to: '0x650184b35df2de407e93cc81393fc001542ec6b0'
  ok: true
  says: the same owner account later sent a paidProxyTransfer to a newer contract, and it succeeded
  for:
  - what
- id: newer-token
  call: '0x650184b35df2de407e93cc81393fc001542ec6b0'
  fn: tokenContract()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the newer contract moves USDC too
  for:
  - what
- id: recover
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 113
  - 118
  has: address signer = ECDSA.recover(hash, signature.v, signature.r, signature.s);
  says: proxyTransfer recovers the signer of the transfer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 115
  - 118
  has: if (signer != from) {
  says: the call reverts unless the recovered address is the user whose USDC moves
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: move
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  line: 121
  has: c.transferFrom(from, to, value);
  says: proxyTransfer moves the tokens from the signer to the recipient and pays the owner nothing
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: paid
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 230
  - 237
  has: c.transferFrom(from, recepient, fee);
  says: paidProxyTransfer makes the same check, then moves a fee from the user to a recipient the owner names
  for:
  - evidence-1
  - justification
- id: gate
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 94
  - 97
  has: ) external onlyOwner {
  says: proxyTransfer can be called by the contract's owner alone
  for:
  - evidence-2
  - justification
  - what
- id: gate-paid
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 207
  - 211
  has: ) external onlyOwner {
  says: paidProxyTransfer can be called by the contract's owner alone
  for:
  - evidence-2
  - justification
  - what
- id: precompile
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and sets no gas amount
  for:
  - what
- id: empty
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an error, on which recover reverts
  for:
  - justification
  - what
- id: before
  source: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  file: contracts/Proxy.sol
  lines:
  - 98
  - 115
  has: uint256 balance = c.balanceOf(from);
  says: before the recovery this function calls the token's balanceOf and never the user's account
  for:
  - what
- id: permit-static
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/util/SignatureChecker.sol
  line: 64
  has: signer.staticcall(
  says: USDC's permit asks an account with code by a static call, which cannot write storage
  for:
  - what
- id: usdc-impl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: the implementation USDC runs at the block
  for:
  - what
- id: token
  call: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  fn: tokenContract()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token this contract moves is USDC
  for:
  - evidence-3
  - what
  - whose
- id: symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token's own symbol is USDC
  for:
  - what
- id: owner
  call: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  fn: owner()(address)
  is: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-eoa
  code: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: empty
  says: the owner is a plain account with no code
  for:
  - what
- id: owner-live
  nonce: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 65
  says: the owner's account has sent transactions
  for:
  - notes
- id: user-refused
  call: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  data: '0x6bf1b69c00000000000000000000000092ca55ab00022ef39e530379a18d6391ba225b70000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b15c33e42658b4c62918aeef504427b60edd4b6ac63ffd72f4af0b63ed1baf12c26cdc0e62613ac1eee298a515fdc85921a47a67cb1711b74d5dde17e175b0625'
  from: '0x92ca55ab00022ef39e530379a18d6391ba225b70'
  reverts_with: '0x118cdaa7'
  says: 'the signer itself sends its own valid signed transfer and is refused: it is not the owner'
  for:
  - evidence-2
  - justification
  - what
- id: open
  call: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  data: '0x6bf1b69c00000000000000000000000092ca55ab00022ef39e530379a18d6391ba225b70000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b15c33e42658b4c62918aeef504427b60edd4b6ac63ffd72f4af0b63ed1baf12c26cdc0e62613ac1eee298a515fdc85921a47a67cb1711b74d5dde17e175b0625'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 0x
  says: the same call from the owner passes at the block, for a transfer of 0 USDC signed by a throwaway test key
  for:
  - what
- id: wrong-signer
  call: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  data: '0x6bf1b69c000000000000000000000000e3a5c73d02621d4d91409cc28803a933bd12d03c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b15c33e42658b4c62918aeef504427b60edd4b6ac63ffd72f4af0b63ed1baf12c26cdc0e62613ac1eee298a515fdc85921a47a67cb1711b74d5dde17e175b0625'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  reverts_with: '0x4b800e46'
  says: the owner's call reverts when the recovered address is not the user named in it
  for:
  - notes
- id: direct
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x92ca55ab00022ef39e530379a18d6391ba225b70'
  is: true
  says: a user calls transfer on USDC directly, with no signature argument
  for:
  - action
  - evidence-3
  - justification
- id: allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x877ba43db430767a76f5eceebe07c770c02362ee'
  - '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  is: 115792089237316195423570985008687907853269984665640564039457584007913092635854
  says: an account whose transfers were relayed here still lets this contract move its USDC, so a new relay needs
    no new permit
  for:
  - what
- id: unpaused
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: paused()(bool)
  is: false
  says: USDC transfers are not paused at the block
  for:
  - evidence-3
- id: no-1271
  selector: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account to check its own signature (ERC-1271)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x520d257881e7941954bd2f44c01c8ff3ac64086e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the older ERC-1271 selector is absent too
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-520d2578, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''a newer copy'' is wrong; 0x650184b3 runs different code (it has a sender role this
    contract lacks) and has another owner. Say ''a newer contract''. The rest of the card holds, and the address
    is not shown to be retired (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A USDC transfer relay: the user signs, only the owner sends, the user keeps a direct transfer: PQ-19,
    INFORMATIONAL, no-vouch. The owner''s relay call still passes at the block, so this is not a retired copy, though
    its relays moved to a newer contract in 2024. Mine after the refuter''s objection: ''a newer copy'' now says
    ''a newer contract'', since that one runs different code.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A USDC transfer relay: the user signs, only the owner sends, the user keeps a direct transfer: PQ-19, INFORMATIONAL, no-vouch. The owner's relay call s"
  claims: "5c7c073d9655c4591355871f12b79a448a24dfb6c601018c4ac48fe7e8597202"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the owner sends the relay and the plain proxyTransfer pays it nothing, so no-vouch stays; paid form pays a recipient the owner names; checks ok on node"
  claims: "5120a2cdc81938ded047c16e5a8595446bba9b944950452f125b526e76355102"
related: []
---

## What happens

The owner relays USDC transfers that users sign. The plain proxyTransfer pays the owner nothing; paidProxyTransfer sends its fee to a recipient the owner names. The path is open; later relays used a newer contract. A user with real code fails the check; an EIP-7702 delegation still passes.

## Evidence

- [proxyTransfer](https://etherscan.io/address/0x520d257881e7941954bd2f44c01c8ff3ac64086e#code) recovers the signer with ECDSA and reverts unless it is the user whose USDC moves; paidProxyTransfer does the same and adds a fee.
- [Both functions](https://etherscan.io/address/0x520d257881e7941954bd2f44c01c8ff3ac64086e#code) accept calls from the contract's owner alone; a user who sends its own signed transfer is refused.
- [This transaction](https://etherscan.io/tx/0xa7978548b72698103f2b64aa3e2cf9a2d3f9e50bde3b75a91c085f218a6b7e4b) shows the owner relaying two users' signed transfers; a user can also call transfer on USDC directly.

## Reviewer notes

### Mechanism

proxyTransfer (Proxy.sol 55-92, 94-122, 124-163) and paidProxyTransfer (165-205, 207-238, 240-281) are onlyOwner. Each hashes from, to, value, deadline and the user's current token balance (plus a fee when paid), recovers the signer with OpenZeppelin ECDSA.recover, reverts with ERC2612InvalidSigner unless signer equals from, then calls transferFrom on the token. The permit forms first call permit on the token. ECDSA.sol 142-145 calls ecrecover and treats the zero address as an error, so a user with real code makes the call revert; a delegation still recovers. The token is USDC, set in the constructor with no setter. Before the recovery the contract calls only the token, and the sender is the owner, a plain account. With a permit, USDC may ask a user's code about the permit signature, but by a static call, which cannot write the vouch. The plain proxyTransfer pays the owner nothing; paidProxyTransfer sends a fee to a recipient the owner names (check paid). Under the owner's sender ruling the owner is a set party that loses nothing on the plain path, so no-vouch stays. The user loses the relayed transfer, in which the owner pays the gas; its USDC stays in its own account and transfer stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in this contract: neither isValidSignature selector is in the runtime code; a permit is checked by USDC itself and this contract's check is ECDSA in all six functions.
- Ruled out: a signer who can send the call: the same signed call that passes from the owner reverts from the signer with OwnableUnauthorizedAccount.
- Stays no-vouch: the owner sends and the plain proxyTransfer pays it nothing (checks gate, move); the paid form sends its fee to a recipient the owner names (check paid).
- Ruled out: a closed path: owner() is a plain account with nonce 65, USDC is not paused, and a signed 0 USDC transfer from a throwaway key passes at the block.
- Ruled out: a stored key, a rechecked signature or a fixed gas amount: the recovered address is compared with the from argument, the check is in the call that moves the tokens, and ecrecover forwards the gas left.
- Ruled out: a retired copy: the owner later sent signed USDC relays to a newer contract, 0x650184b3. But this address still runs: a signed call from its live owner passes at the block, and an account that used it, 0x877ba43d, still gives it a near-unlimited USDC allowance; the owner's 65 transactions call this address last at block 19,625,072.
- Ruled out: an amount held here: the tool reads $0; the tokens that move are the users' own.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the owner sends and earns nothing on the plain path; stays no-vouch.
