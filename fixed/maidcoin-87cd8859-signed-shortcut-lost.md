---
id: maidcoin-87cd8859-signed-shortcut-lost
format: 2
title: MaidCoin permit refuses holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  name: maidcoin
  code: verified
  code_url: https://etherscan.io/address/0x87cd885942670a1c09807ff614c463d8b2c0f6bf#code
  copies: 2
  family: 5b040193558913a974e94c4f890cd7b2
  upgradeable: 'no'
  admin: '0x77466365e1be100f8e1ac907afe4151ea21c528e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: approve-call
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000004'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  is: 'true'
  says: a holder sets its own allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: sigstr
  bytecode: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  has: 5afa
  says: the code calls a precompile with all remaining gas (GAS STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: permit runs at the block and refuses a signature whose recovered address is not the holder
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: owner()(address)
  is: '0x77466365e1be100f8e1ac907afe4151ea21c528e'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x77466365e1be100f8e1ac907afe4151ea21c528e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x77466365e1be100f8e1ac907afe4151ea21c528e'
  is: 152
  says: the owner key has sent 152 transactions
  for:
  - what
- id: mint-owner-only
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: mint is refused to a caller who is not the owner
  for:
  - evidence-2
  - what
- id: tokname
  call: '0x87cd885942670a1c09807ff614c463d8b2c0f6bf'
  fn: name()(string)
  is: MaidCoin
  says: the token calls itself MaidCoin
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87cd8859, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified-in-dossier MaidCoin token: permit compares the ECDSA-recovered signer with the holder
    and never asks the holder''s code; approve stays open. Supply is 0 at the block and a live owner key can mint.
    A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Reader''s correction:
    verify_card found the contract name empty while the tool reads maidcoin; I added a name() check and stated the
    name. Candidate; whose left empty as nobody holds tokens.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e2f617b60cabc0d328f4981fe385a744f21dbb75eb649178725ae9072b8a703b"
related: []
---

## What happens

This MaidCoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block its supply is zero; its owner, a live key, can mint.

## Evidence

- [permit](https://etherscan.io/address/0x87cd885942670a1c09807ff614c463d8b2c0f6bf#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [totalSupply](https://etherscan.io/address/0x87cd885942670a1c09807ff614c463d8b2c0f6bf#readContract) is zero at this block, and mint reverts for any caller but the owner.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode and a decompiler's output. permit (selector d505accf) checks the deadline, builds an EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all remaining gas, and reverts with 'UniswapV2: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the holder; it then sets the allowance. approve sets the caller's own allowance without a signature. mint is guarded by the Ownable check. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, all remaining gas.
- Ruled out: a closed path: permit runs at the block (a bad signature reverts with INVALID_SIGNATURE, not a pause), and the owner is an account without code with 152 transactions that can mint.
- Ruled out: the verified copy at 0xb29e76bfdf20dfc9721b426ac91f752a493ab99f: its code differs (6,236 bytes against 3,524), so its source lines are not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
