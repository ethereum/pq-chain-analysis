---
id: tornomytokengateway-5352c7d3-rotate-signer-before-migrating
format: 2
title: tLTC gateway stops minting if its mint key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint key's account moves to real code; the owner or the key can set a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  name: TornomyTokenGateway
  code: verified
  code_url: https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint authority with updateMintAuthority before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  line: 1662
  has: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  line: 1663
  has: return mintAuthority == signer;
  says: the recovered address must equal the stored mint authority
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  line: 1569
  has: if (!verifySignature(signedMessageHash, _sig)) {
  says: mint reverts when the signature check fails
  for:
  - evidence-1
  - what
- id: mints
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  line: 1598
  has: token.mint(_recipient, receivedAmount);
  says: a valid request mints tokens to the recipient
  for:
  - what
- id: setter
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  lines:
  - 1498
  - 1508
  has: mintAuthority = _nextMintAuthority;
  says: updateMintAuthority stores a new mint authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  file: TornomyTokenGateway.sol
  line: 1445
  has: msg.sender == mintAuthority || msg.sender == owner(),
  says: the owner or the current mint authority may call updateMintAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authority
  call: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  fn: mintAuthority()(address)
  is: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  says: the mint authority at the block
  for:
  - evidence-2
- id: authcode
  code: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  is: empty
  says: the mint authority has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  fn: owner()(address)
  is: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  is: 36
  says: the owner has sent 36 transactions
  for:
  - notes
- id: tokenowner
  call: '0xf2645964c1701d62d960010fc6d036ae3c37d0ba'
  fn: owner()(address)
  is: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  says: the gateway owns the token, so it is the one that mints it
  for:
  - what
- id: symbol
  call: '0xf2645964c1701d62d960010fc6d036ae3c37d0ba'
  fn: symbol()(string)
  is: tLTC
  says: the token is tLTC
  for:
  - what
- id: supply
  call: '0xf2645964c1701d62d960010fc6d036ae3c37d0ba'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tLTC exists
  for:
  - what
- id: nextn
  call: '0x5352c7d32c79435bdfc0c58523353957466552ad'
  fn: nextN()(uint256)
  is: '0'
  says: no mint or burn has been recorded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5352c7d32c79435bdfc0c58523353957466552ad'
  is: '0'
  says: the gateway holds no ETH
  for:
  - notes
- id: tltcbal
  call: '0xf2645964c1701d62d960010fc6d036ae3c37d0ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5352c7d32c79435bdfc0c58523353957466552ad'
  is: '0'
  says: the gateway holds no tLTC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5352c7d3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: #2921: INFORMATIONAL notice: breaks only if the mint key moves its account to code, and the owner
    or the key can replace it with updateMintAuthority; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == mintAuthority (lines 1569, 1662-1663), no ERC-1271 path; updateMintAuthority (1498-1508) lets owner or key rotate; node reads match"
  claims: "1ad89a3a681c375848ea3de0a50266383c05cf3239f209239a699099bf878638"
related: [tornomytokengateway-14f8b348-rotate-signer-before-migrating]
---

## What happens

This gateway owns tLTC and mints it when a request carries an ECDSA signature from one stored mint authority key. If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working. No tLTC has been minted yet, and the owner or the key itself can set a new key.

## Evidence

- [verifySignature](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) lets the owner or the mint authority replace the key; both are accounts without code.

## Reviewer notes

### Mechanism

mint hashes symbol, recipient, amount, caller and nHash, rejects a spent hash, and calls verifySignature (line 1569). verifySignature (lines 1656-1664) wraps the hash as an eth_sign message, recovers it with the ECDSA library (65-byte signature, low s, v 27/28, then ecrecover, line 134) and returns mintAuthority == signer. On success it marks the hash spent and mints the amount minus the fee to the recipient and the fee to feeRecipient through the tLTC token, whose owner is this gateway (token mint is onlyOwner, line 1330). updateMintAuthority (lines 1498-1510) is guarded by onlyOwnerOrMintAuthority (line 1445): the owner (no code, 36 transactions) or the current authority (no code, nonce 0) can set any non-zero new key. At the block nextN is 0 (no mint or burn ever recorded), tLTC's supply is 0, and the gateway holds no ETH and no tLTC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an authority with code: verifySignature has none (lines 1656-1664).
- Ruled out: a rated rechecked-signature issue: the mint authority can already void unredeemed mint signatures without migrating, by setting a new key through updateMintAuthority.
- Ruled out: a fixed gas amount: the ECDSA library calls ecrecover through Solidity, which forwards all gas (line 134).
- Ruled out: an unused address: the gateway is initialized (owner, mint authority and token set) and owns its token, so the signed mint path is live though never used.
- Ruled out: the copy 0x14f8b3488d07118ca6885568a61797a9c93593c0 (tDOGE gateway, same code, same owner and mint authority) has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
