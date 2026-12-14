---
id: zerc20-4388d561-signed-shortcut-lost
format: 2
title: zBNB holders that take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the permit shortcut; approve sets the same allowance,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4388d5618b9e13bd580209cdf37a202778c75c54'
  name: zERC20
  code: verified
  code_url: https://etherscan.io/address/0x857afa597b87513df9b2317a60677a617a6ac748#code
  proxy_of: '0x857afa597b87513df9b2317a60677a617a6ac748'
  copies: 6
  family: 9516c9c2bee2b3f2494c611237912de7
  upgradeable: 'yes'
  admin: '0x43010855b94e65e77679fe81af2047719f67b1fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve on chain before moving an account to real code; the permit shortcut stops and nothing
  is locked.
evidence_level: source
checks:
- id: permit-recover
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.0-rc.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.0-rc.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the permit
  for:
  - evidence-1
- id: permit-sets-allowance
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.0-rc.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: an accepted permit sets the same allowance approve sets
  for:
  - justification
  - what
- id: permit-body
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.0-rc.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: if (block.timestamp > deadline)
  says: 'guard: permit has no modifier; it checks only the deadline, the nonce and the signer'
  for:
  - notes
- id: approve-direct
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.0-rc.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: a holder sets the allowance for itself with a direct approve call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x857afa597b87513df9b2317a60677a617a6ac748'
  file: dependencies/@openzeppelin-contracts-5.6.0-rc.0/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - notes
- id: no-pause
  selector: '0x857afa597b87513df9b2317a60677a617a6ac748'
  fn: paused()
  absent: true
  says: 'guard: the running code has no pause function'
  for:
  - notes
- id: no-contract-signatures
  selector: '0x857afa597b87513df9b2317a60677a617a6ac748'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check is in the running code
  for:
  - evidence-1
- id: permit-selector
  selector: '0x857afa597b87513df9b2317a60677a617a6ac748'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code carries the permit entry point
  for:
  - notes
- id: supply
  call: '0x4388d5618b9e13bd580209cdf37a202778c75c54'
  fn: totalSupply()(uint256)
  is: 20100000000000000
  says: the token's whole supply is 0.0201 zBNB
  for:
  - evidence-3
  - what
- id: permit-live
  call: '0x4388d5618b9e13bd580209cdf37a202778c75c54'
  data: '0xd505accf0000000000000000000000006ccf1480153bb8cff408e6502078405bdbebe370000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bab586de05e25c2c30bf8c1f02f1f3e46b8a25197376bc1ff14b7396ed01b333c0a9e406a9a704ac1d98189d32fd42f4016f8e200067fa4d48f01df48d956a4ac'
  from: '0x6ccf1480153bb8cff408e6502078405bdbebe370'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block
  for:
  - evidence-3
  - what
- id: approve-call
  call: '0x4388d5618b9e13bd580209cdf37a202778c75c54'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x6ccf1480153bb8cff408e6502078405bdbebe370'
  is: true
  says: a fresh account's approve call returns true at the block
  for:
  - action
  - evidence-2
- id: eip-8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4388d561, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: zBNB (zERC20) proxy 0x4388d561, implementation 0x857afa59 read at the block. ERC20PermitUpgradeable.permit
    recovers the signer with ECDSA (ECDSA.sol line 190, the precompile) and requires it to be the owner named in
    the call, then sets the same allowance approve sets; no ERC-1271 check is in the code, and the permit path is
    live (no paused() function, supply 0.0201 zBNB, a fresh permit accepted in an eth_call). PQ-19 migration notice,
    INFORMATIONAL rather than the study''s LOW: a holder loses only the signed route, by moving its own account
    to real code, and approve keeps working. Refuter could not break it and agreed. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit (d505accf) recovers with ECDSA and sets the same allowance approve sets, a fresh permit and approve both succeed, and the path is live (no pause, nonzero supply)."
  claims: "265ff4d4bbcc4d0a85f0bc46d5b4a2cb7bce9f2c2f7b3ab55d29a4247090e10b"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: permit recovers with ECDSA, requires the owner, sets the same allowance approve sets; a fresh permit and approve succeed at the block."
  claims: "265ff4d4bbcc4d0a85f0bc46d5b4a2cb7bce9f2c2f7b3ab55d29a4247090e10b"
related: []
---

## What happens

zBNB lets a holder approve a spender with an ECDSA permit signature or by calling approve directly. A holder whose account takes real code loses the permit and keeps approve, so nothing is locked; an EIP-7702 delegation still works. The token's supply is 0.0201 zBNB and the permit path is live.

## Evidence

- The [verified source](https://etherscan.io/address/0x857afa597b87513df9b2317a60677a617a6ac748#code) recovers each permit with ECDSA and requires the signer to be the owner named in it; no contract-signature check exists.
- The same allowance is set by [approve](https://etherscan.io/address/0x857afa597b87513df9b2317a60677a617a6ac748#code), which a holder calls for itself.
- [The token](https://etherscan.io/address/0x4388d5618b9e13bd580209cdf37a202778c75c54) has a supply of 0.0201 zBNB, and a permit signed by a fresh account is accepted at the block.

## Reviewer notes

### Mechanism

This address is a proxy; it delegates to the implementation at 0x857afa597b87513df9b2317a60677a617a6ac748. ERC20PermitUpgradeable.permit (lines 47-70) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 64, the ecrecover precompile at ECDSA.sol line 190), reverts unless the signer is the owner named in the call (line 65) and then calls _approve (line 69). ERC20Upgradeable.approve (lines 143-147) calls the same _approve with msg.sender as the owner, so a holder sets the same allowance without a signature. The permit function has no modifier, the running code has no paused() function, and the token's supply is nonzero, so the signed path is live at the block; a permit signed by a fresh account is accepted in an eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: A pause, window, phase or cap on the permit path: none; permit has no modifier, the running code has no paused() selector, and the token's supply is nonzero.
- Ruled out: An ERC-1271 path for signers with real code: none; both isValidSignature selectors are absent from the running code and permit calls only ECDSA.recover.
- Ruled out: The proxy's own 163-byte code only delegates; every source, selector and call check above reads the implementation, and the state reads go through the proxy.
- Ruled out: Five other addresses run the same code; this card's facts, state and checks are this address's own.
- Ruled out: No replay is listed for this code family in the dossier, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
