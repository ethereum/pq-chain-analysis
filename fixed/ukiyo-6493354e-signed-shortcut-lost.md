---
id: ukiyo-6493354e-signed-shortcut-lost
format: 2
title: Ukiyo holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  name: Ukiyo
  code: bytecode
  code_url: https://etherscan.io/address/0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6#code
  copies: 3
  family: 8150236f987536419b99c1bd8a02f86b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Grant allowances with approve rather than permit before moving an account to real code; the permit path
  stops for accounts with real code.
evidence_level: bytecode
checks:
- id: name-ok
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: name()(string)
  is: Ukiyo
  says: the token's name is Ukiyo
  for:
  - name
  - what
- id: symbol-ok
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: symbol()(string)
  is: UKY
  says: the token's symbol is UKY
  for:
  - what
- id: supply-ok
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: totalSupply()(uint256)
  is: 1000014288022616730
  says: the token has a supply of 1000014288022616730 base units at this address, so it is in use here
  for:
  - what
- id: hub-balance
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x695d4cccb9ccf5e734ef9c41cea65522948471b3'
  is: 958968702555363394
  says: one contract holds 958968702555363394 of the supply's base units; the rest sits at small holders
  for:
  - what
- id: contract-balance
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  is: 0
  says: the token contract holds none of its own token
  for:
  - notes
- id: treasury-balance
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66C0cF5461B8679c46de37fc7cECf2Bc3729Ac1e'
  is: 0
  says: the treasury address holds none of the token
  for:
  - notes
- id: permit-fn
  selector: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: approve(address,uint256)
  says: the code dispatches a direct approve
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the digest is the standard EIP-2612 permit struct
  for:
  - evidence-1
- id: gas-fwd
  bytecode: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  has: '0x90855afa15'
  says: the recovery is called with all remaining gas, not a fixed small amount
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6548ddfd3DAC29D9b38d9301Cba951D2E2988F98'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 28
  - '0x9534886ec213a39cf9dae8cd4190c735c26632cbac833309475cd012bee74630'
  - '0x5505b6608256ec91e77a4c53701e59d1ff7638fb685af4b012bfa81be547b600'
  from: '0x0000000000000000000000000000000000001234'
  is: ''
  says: a valid permit signature for the holder named in the call passes, sent from a third address
  for:
  - evidence-1
  - justification
- id: permit-wrong-owner
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000ABC12'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 28
  - '0x9534886ec213a39cf9dae8cd4190c735c26632cbac833309475cd012bee74630'
  - '0x5505b6608256ec91e77a4c53701e59d1ff7638fb685af4b012bfa81be547b600'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: INVALID_SIGNER
  says: 'the same signature under another holder name reverts: the recovered address must equal the holder named
    in the call'
  for:
  - evidence-1
  - what
- id: permit-no-recovery
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6548ddfd3DAC29D9b38d9301Cba951D2E2988F98'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 28
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: INVALID_SIGNER
  says: 'a recovery that returns no address reverts: the branch a signer with real code takes under EIP-8151'
  for:
  - action
  - justification
  - what
- id: approve-ok
  call: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x6548ddfd3DAC29D9b38d9301Cba951D2E2988F98'
  is: true
  says: a holder grants the allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moves-90d
  logs: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25790000
  count: 43
  says: 'the token''s balance moves in the 90 days to the block: 43 Transfer events in dust amounts, the last a
    mint and a burn'
  for:
  - what
- id: moves-after
  logs: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26376000
  count: 0
  says: no Transfer event after block 26375593, the last balance move
  for:
  - what
- id: no-approvals
  logs: '0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26240000
  count: 0
  says: no allowance was granted in the 200,000 blocks before the block
  for:
  - notes
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change the study pins: a recovery returns nothing for an account with real code, and an EIP-7702 delegation
    still recovers'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6493354e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ukiyo (UKY), an ERC-20 with EIP-2612 permit (unverified 3,655-byte code; the refuter''s disassembly
    backs the bytecode checks): permit requires the ecrecover return to be non-zero and equal to the holder named
    in the call (INVALID_SIGNER otherwise) and consumes the holder''s nonce, while approve writes the same allowance
    slot from the caller with no signature and no gate - the PQ-19 shape, INFORMATIONAL (the row was LOW), kept
    a candidate by its bytecode evidence with the refuter''s re-run as the second check: a holder whose account
    takes real code loses permit and keeps approve; a delegation still recovers; nothing is locked. The token is
    live and check-backed: name and symbol re-read, supply 1,000,014,288 base units with 95.9% at one unidentified
    contract (an open question the card honestly keeps) and 43 Transfers ending at block 26,375,593; the treasury
    is latched shut so nobody can retake it. Refuter agreed with no objections (13 attempts); reader settled from
    the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the EIP-2612 permit (selector re-read) checks the deadline, consumes the holder's nonce, hashes the standard permit struct with the cached domain separator and recovers through the precompile with all remaining gas (not PQ-14), reverting INVALID_SIGNER unless the recovered address equals the holder named in the call, while approve writes the same allowance slot from the caller with no signature - the PQ-19 shape: a holder whose account takes real code loses permit and keeps approve, and an EIP-7702 delegation still recovers. The executed probes back it (a valid third-sender signature passes; wrong-owner and no-recovery reverts at the block). The token is live and check-backed: name and symbol re-read, supply 1,000,014,288 base units with 958,968,702 base units at one contract and the rest at small holders, and balance movements in the 90 days to the block. Neither ERC-1271 selector exists. INFORMATIONAL fits; nothing is locked. The one open question (who runs the 95.9% holder contract) keeps the card a candidate honestly and no sentence rests on it. No other card covers this address."
  claims: "9c938242baef103c0456d4dff75278d53454838626afd8589ed6a3c41f01c383"
related: []
---

## What happens

The Ukiyo (UKY) token lets a holder grant an allowance with an EIP-2612 permit or by approving directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still recovers. Its supply sits mostly at one address; it last moved in the 90 days to the block.

## Evidence

- [permit](https://etherscan.io/address/0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6#code) recovers the signer and reverts with INVALID_SIGNER unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x6493354eb3f3e3e39ade2b93bf694f5fa5613ec6#code) grants the same allowance from the holder's account with no signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline against the block timestamp (reverts PERMIT_DEADLINE_EXPIRED), consumes the holder's nonce (mapping at slot 5), hashes the standard EIP-2612 permit struct (typehash 0x6e71edae...) with the cached domain separator (0x9e06..., returned while the chain id is 1) and calls the signature precompile with all remaining gas. The call reverts with INVALID_SIGNER when the recovery yields no address or one other than the owner argument; on a match it writes keccak(spender, keccak(owner, 4)) - the allowance slot at mapping 4 that approve writes - and emits Approval. approve (0x095ea7b3) writes that slot from the caller with no signature and emits the same event. transfer and transferFrom move balances (mapping at slot 3) and emit a Transfer event whose topic the code copies from its own data section. mint, burn and burnExcess are treasury-only (slot 7, 0x66C0cF5461B8679c46de37fc7cECf2Bc3729Ac1e); setTreasuryAndRenounce is latched shut (owner zero, its one-shot flag set), so nobody can retake the treasury. The recovery is the code's only call to a precompile; the only CALL-family bytes elsewhere sit in the metadata after the code's INVALID.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed recovery gas (the fixed-gas-recovery shape): the recovery call is given all remaining gas, not a constant below 6,100.
- Ruled out: An ERC-1271 path that would still serve holders whose accounts have code: neither isValidSignature selector is in the code, and the calls show the comparison is against the owner argument.
- Ruled out: An unused or retired address: the token has a supply of 1000014288022616730 base units here, its balance moved in the 90 days before the block, and a call with a valid permit signature passes at the block.
- Ruled out: A second signed path: permit is the only function that takes v, r, s, and the recovery is the code's only call to a precompile.
- Ruled out: The row groups three addresses on this code; this card is about this address alone, whose state, holders and activity were read here.

### Questions

- What the contract at 0x695d4cccb9ccf5e734ef9c41cea65522948471b3, which holds 958968702555363394 of the 1000014288022616730 base units, is and who runs it: its code was not read for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
