---
id: unlistedpunks-c257f0d0-fixed-signer
format: 2
title: UnlistedPunks mints stop if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint-signing key moves to real code; the key is fixed in the code and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  name: UnlistedPunks
  code: verified
  code_url: https://etherscan.io/address/0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52678e3bfcc41833f3d8629dba43814a716b2edc'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint-signing key out of real code; this contract cannot change it, so a new signer needs a new
  contract.
evidence_level: source
checks:
- id: recover
  source: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  file: unlisted-punks.sol
  lines:
  - 129
  - 130
  has: require(recovered == SIGNER_PUBLIC_ADDRESS, "invalid signature on mint request");
  says: mint recovers each request's signer with ecrecover and requires it to equal the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  file: unlisted-punks.sol
  line: 43
  has: address constant private SIGNER_PUBLIC_ADDRESS = 0xDFC007450C78c510e597b7281938A9595E988AA4;
  says: the signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  file: unlisted-punks.sol
  lines:
  - 132
  - 134
  has: _owners[request[i].id] = msg.sender;
  says: a valid request mints the token to whoever sends the mint call
  for:
  - what
- id: signer-eoa
  code: '0xdfc007450c78c510e597b7281938a9595e988aa4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xdfc007450c78c510e597b7281938a9595e988aa4'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - evidence-2
- id: supply
  call: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  fn: totalSupply()(uint256)
  is: 366
  says: 366 tokens are minted at the block
  for:
  - evidence-2
- id: withdraw
  source: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  file: unlisted-punks.sol
  lines:
  - 141
  - 144
  has: require(msg.sender == _owner, "only owner allowed");
  says: only the constant owner can withdraw the ETH the mints pay, to itself
  for:
  - whose
- id: owner
  call: '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  fn: owner()(address)
  is: '0x52678E3BfCC41833F3D8629DBa43814A716B2eDC'
  says: the owner that receives withdrawals
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c257f0d0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: should be no-vouch, not third-party: buyers pay nothing before a mint and the contract
    holds $0, so the one who loses is the operator whose key signs, while the buyer sends the checking call (lead''s
    interim rule, #209)'
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UnlistedPunks: mints only against a signing key fixed in the code (no code, nonce 0), with no setter,
    proxy or upgrade; buyers send the mint; withdraw pays only the fixed owner, 0 ETH held (whose operator). PQ-17
    INFORMATIONAL with unfixed: third-party. The refuter asked for no-vouch under the lead''s interim rule (a refused
    buyer is refunded; the operator loses sales); the reader kept third-party because the owner''s PQ-17 ruling
    of 2026-12-19 is the specific rule for a trusted key whose signatures users submit, as on seatstream-5796681c
    and seamore-c27c78b2. Both labels say unfixed.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. UnlistedPunks: mints only against a signing key fixed in the code (no code, nonce 0), with no setter, proxy or upgrade; buyers send the mint; withdraw"
  claims: "daa63a55e50a4b9b16f0fd2d4755ac55a4c0a3fafa0def23147808cf5997c5de"
related: []
---

## What happens

UnlistedPunks mints a token to whoever sends a mint request signed by a key fixed in its code. If that key's account moves to real code, every mint reverts; an EIP-7702 delegation keeps working. Buyers submit the key's signatures and cannot make that account vouch, and no function replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0xc257f0d0def58bcbc2b3a7f3d09e5c285cf26908#code) requires each mint request's recovered signer to equal a constant address.
- The [signing key](https://etherscan.io/address/0xdfc007450c78c510e597b7281938a9595e988aa4) has no code and has sent no transaction; 366 tokens are minted.

## Reviewer notes

### Mechanism

mint(MintRequest[]) (unlisted-punks.sol, lines 123-139) hashes each request's id, cid and price with the Ethereum signed-message prefix, recovers the signer with ecrecover (line 129) and requires it to equal SIGNER_PUBLIC_ADDRESS (line 130), a constant set at line 43. A match mints the token to msg.sender. The contract has no setter, proxy or upgrade path; its only owner functions are withdraw (sends the whole ETH balance to the constant owner) and close (selfdestruct to the owner), neither of which changes the signer. The minter, not the signer, sends the mint transaction, so the signer's account cannot vouch inside it unless the minter's transaction calls the signer's own code first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint has none (lines 123-139).
- Ruled out: a setter or upgrade for the signer: the signer is a constant (line 43) and the contract is not a proxy.
- Ruled out: a closed sale: the code has no pause, cap or end time in mint; whether anyone still mints is not established (the gateway reads logs only 2,000 blocks at a time).
- Ruled out: the key being already a contract: it has no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
