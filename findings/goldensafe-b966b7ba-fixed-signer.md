---
id: goldensafe-b966b7ba-fixed-signer
format: 2
title: 'GoldenSafe: its whitelist signer is fixed and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  name: GoldenSafe
  code: verified
  code_url: https://etherscan.io/address/0xb966b7babebb1ef5af2c54e335fc7cbf795c206b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000899a37e47ab81d70f50230f7efba5e01c220'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code; no function can replace that signer.
evidence_level: source
checks:
- id: verify
  source: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  file: GoldenSafe.sol
  line: 2087
  has: return ECDSA.recover(hash, signature) == signer;
  says: verify recovers the signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: require-sig
  source: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  file: GoldenSafe.sol
  line: 2112
  has: 'require(verify(hash, signature), "FT: Invalid Sig");'
  says: whitelistMint requires that check
  for:
  - evidence-1
  - what
- id: signer-decl
  source: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  file: GoldenSafe.sol
  line: 2064
  has: address private signer = 0x000095E56B93a84b5d08123C407b428D6102FA51;
  says: the signer is written in its declaration, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  slot: 18
  is: '0x0000000000000000000000000095e56b93a84b5d08123c407b428d6102fa5100'
  says: the stored signer at the block is 0x000095e56b93a84b5d08123c407b428d6102fa51
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x000095e56b93a84b5d08123c407b428d6102fa51'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  fn: totalSupply()(uint256)
  is: '685'
  says: 685 boxes are minted at the block
  for:
  - evidence-3
  - what
- id: max
  call: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  fn: MAX_SUPPLY()(uint256)
  is: '1000'
  says: the supply cap is 1,000
  for:
  - evidence-3
  - what
- id: paused
  call: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  fn: owner()(address)
  is: '0x0000899a37e47ab81d70f50230f7efba5e01c220'
  says: the owner is a different account from the signer
  for:
  - notes
- id: used
  tx: '0xac681cc36fd3b43afcdf9a10d86045fc8791ff2ea6cc33f8ac115de3be4a781e'
  to: '0xb966b7babebb1ef5af2c54e335fc7cbf795c206b'
  ok: true
  says: a whitelistMint to this contract succeeded
  for:
  - notes
- id: "who-sends"
  source: "0xb966b7babebb1ef5af2c54e335fc7cbf795c206b"
  file: "GoldenSafe.sol"
  line: 2122
  has: "_safeMint(msg.sender, _mintAmount);"
  says: "whitelistMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b966b7ba, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GoldenSafe''s free whitelist mint accepts only one ECDSA signer stored at deployment (slot 18),
    which no function replaces; the old row named the owner as signer and a setter, both wrong. Moved to fixed-signer,
    PQ-17, INFORMATIONAL (was LOW): whitelist mints stop if that signer''s account takes real code; the paid public
    mint is a different act. Fix: the signer''s holder keeps that account without code while the whitelist runs.
    Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; the whitelist signer is set at deployment and no function writes it, so PQ-17 fixed-signer, INFORMATIONAL"
  claims: "f5a7bf06cad3f43787800eb1787a80fc4ecc2e73a63050817c935383b3909dc0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlisted buyers bring the key's signature and lose the whitelist mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "a0b56ff2c0918c0d1e519a6d1ab893076fec9f8bdf7481812b1ec7982f552f6c"
related: []
---

## What happens

GoldenSafe mints whitelist boxes only with an ECDSA signature from one signer set at deployment. If that account takes real code, whitelist mints fail. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working. At the block 685 of 1,000 boxes are minted and minting is not paused.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xb966b7babebb1ef5af2c54e335fc7cbf795c206b#code) requires that ECDSA recovers the stored signer; the code never asks that account.
- The signer is [0x0000…fa51](https://etherscan.io/address/0x000095e56b93a84b5d08123c407b428d6102fa51), an account without code, written at deployment; the source has no function that changes it.
- At the block [the contract](https://etherscan.io/address/0xb966b7babebb1ef5af2c54e335fc7cbf795c206b#readContract) has minted 685 of 1,000 boxes and is not paused.

## Reviewer notes

### Mechanism

whitelistMint (GoldenSafe.sol, line 2099) builds an eth-signed hash of the caller, the amount and a nonce, and requires verify (line 2112), which compares ECDSA.recover with the private stored signer (line 2087). The signer is set in its declaration (line 2064) and sits in storage slot 18 beside puzzleRequired; a search of the whole verified source finds no other write to it, and the contract is not a proxy and has no delegatecall path. The signer 0x000095e5...fa51 has no code and nonce 0. Neither isValidSignature selector is in the runtime code. A successful whitelistMint by the owner (tx 0xac681cc3..., block 14,386,136) shows the signed path was used. Under EIP-8151 recover returns nothing for an account with real code, so OpenZeppelin's recover reverts and whitelistMint fails; a delegated account still recovers. The owner is 0x0000899a...c220, a different account from the signer. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The earlier row said the signer is the owner and can be handed over: the owner (owner() at the block) is 0x0000899a...c220 while the stored signer is 0x000095e5...fa51, and no function replaces the signer, so the root issue is a fixed signer, not a rotatable one.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and verify has no code branch.
- Ruled out: A closed path: totalSupply is 685 below MAX_SUPPLY 1,000 (no setter for MAX_SUPPLY), and paused is false, so whitelistMint can still run.
- Ruled out: A direct path for the same act: the public mint (line 2129) also mints, but it is a separate paid sale with its own cap and owner settings, not the free whitelist mint; whitelistMint itself always needs the signature.
- Ruled out: A break with nobody migrating: the recovery uses Solidity's ecrecover with all remaining gas, with no fixed gas amount.
- Ruled out: Holdings: the tool reads 0 ETH and no priced tokens; staked boxes sit at per-token derived addresses, not at this contract. Nothing on the card says it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
