---
id: bustadtoken-ee31e859-signed-shortcut-lost
format: 2
title: Bustad Coin holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A gasless approval path stops for holders whose accounts take real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  name: BustadToken
  code: verified
  code_url: https://etherscan.io/address/0xee31e8597d972cfd136042719bdbc8b24020f0d0#code
  copies: 2
  family: c8534464bc5bd7c1c8bfd7b3343e2c87
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly once an account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-fn
  source: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  file: draft-ERC20Permit.sol
  lines:
  - 41
  - 60
  has: function permit(
  says: the token has a permit function taking the owner, spender, value, deadline and a signature
  for:
  - what
- id: permit-recover
  source: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  file: draft-ERC20Permit.sol
  lines:
  - 56
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner
  says: permit recovers the signature with ECDSA and requires the recovered address to be the allowance owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  file: draft-ERC20Permit.sol
  line: 59
  has: _approve(owner, spender, value);
  says: permit sets the spender's allowance on the owner the signature recovers
  for:
  - what
- id: precompile
  source: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery behind permit is a plain call to the ecrecover precompile, with no gas amount set
  for:
  - evidence-1
  - what
- id: approve
  source: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  file: ERC20.sol
  lines:
  - 136
  - 140
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-selector
  selector: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code serves the permit function the verified source shows
  for:
  - notes
- id: approve-selector
  selector: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  fn: approve(address,uint256)
  says: the deployed code serves the approve function the verified source shows
  for:
  - evidence-2
- id: no-erc1271
  bytecode: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is absent from the bytecode, so permit has no contract-signature fallback
  for:
  - notes
- id: token-name
  call: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  fn: name()(string)
  is: Bustad Coin
  says: the token's name is Bustad Coin
  for:
  - what
- id: supply
  call: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  fn: totalSupply()(uint256)
  is: 93407956972282723685063
  says: the token's supply at the block, so the permit path has a live token to serve
  for:
  - what
- id: not-paused
  call: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: code-bytes
  code: '0xee31e8597d972cfd136042719bdbc8b24020f0d0'
  is: contract
  bytes: 8978
  says: the address holds 8,978 bytes of contract code, as the tool's facts read
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xee31e859, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BustadToken (Bustad Coin, BUSC), a standard OpenZeppelin v4.4.1 ERC-20Permit token: its gasless
    permit path recovers only through the ecreover precompile with require(signer == owner) and no ERC-1271 selector
    in the 8,978-byte code, so a holder whose account takes real code loses permit while a direct approve keeps
    working; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as
    a migration notice. The token is live: not paused, about 93,408 BUSC of supply at the block, not a proxy. Activity
    is not established (no scan or use leads in the dossier; log reads out of scope for an agent), and no project
    could be stated from source or chain, so facts.project stays empty. Author and refuter agree; no correction
    was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: permit recovers through the ecrecover precompile and reverts on an empty answer, approve sets the same allowance with no signature, all node checks ok, no other finding filed."
  claims: "62950042ce429ffbec6b3eb6105298ce16fb85b664366ca59f77046769d41846"
related: []
---

## What happens

Bustad Coin lets a holder set a spending allowance by signing a permit message instead of sending a transaction. A holder whose account takes real code loses this path; an EIP-7702 delegation keeps working. The holder can still call approve directly, so nothing is locked; about 93,408 BUSC exist.

## Evidence

- [permit](https://etherscan.io/address/0xee31e8597d972cfd136042719bdbc8b24020f0d0#code) recovers the signature with the ecrecover precompile and requires the recovered address to be the allowance owner.
- [approve](https://etherscan.io/address/0xee31e8597d972cfd136042719bdbc8b24020f0d0#code) sets the same allowance from the holder's own call and needs no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 41-60) hashes the typed permit message, calls ECDSA.recover(hash, v, r, s) (line 56), which calls the ecrecover precompile (ECDSA.sol, line 169), and requires the recovered address to equal the allowance owner (line 57) before setting the allowance with _approve (line 59). Under EIP-8151 the precompile returns an empty answer when the recovered account holds real code, so ECDSA.recover reverts and the allowance is not set; with an EIP-7702 delegation the recovery still succeeds. approve (ERC20.sol, lines 136-140) sets the same allowance from the holder's own call and reads no signature; increaseAllowance (line 181) is a second direct way. At the block the token is live: not paused, 93,407.96 BUSC of supply at 18 decimals, fee collector 0x1Ce5934a7F1fB604f212eb4178a36eF9efD20842. The role-gated functions (mint, pause, fees) do not touch the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path or second signature scheme: the only recovery in the code is the precompile call behind permit, and the ERC-1271 selector is absent from the bytecode.
- Ruled out: The direct path exists and is open: approve needs no signature, and the token is not paused at the block.
- Ruled out: Nothing fails under the change while nobody migrates: the recovery is a plain precompile call with no fixed gas amount, so only its higher price remains.
- Ruled out: No real transaction or replay is cited: the study's tables hold none for this address, so the card rests on the verified source and the state at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
