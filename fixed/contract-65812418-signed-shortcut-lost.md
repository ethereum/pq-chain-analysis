---
id: contract-65812418-signed-shortcut-lost
format: 2
title: Token holders lose signed permit approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature from the holder; approve by direct call still works, so a way
  of signing is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  code: bytecode
  code_url: https://etherscan.io/address/0x658124187b417d1f716ba62cefb92b88bef2309e#code
  copies: 4
  family: e438b1d5cbfad172c43960a2722ed22a
  upgradeable: 'no'
  admin: '0x9d0ec5436fdd0e8a117fc77dbcbe94aecc922259'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders by a direct approve call, not a signed permit, once your account takes real code.'
evidence_level: bytecode
checks:
- id: permit
  selector: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: approve
  selector: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  fn: approve(address,uint256)
  says: the token has a direct approve function a holder can call itself
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  has: 6001888888886040515f81
  says: the code calls the ecrecover precompile at address 1 with the digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  has: 14610eac57808a6040517f4b800e46
  says: the recovered address is compared with the holder and a mismatch reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  bytecode: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 tokens
  for:
  - what
- id: selfbal
  call: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x658124187b417d1f716ba62cefb92b88bef2309e'
  is: '1000000000000000000000000000'
  says: the contract itself holds the whole supply
  for:
  - what
- id: minted
  call: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  data: '0xc54d668f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'TOTAL_MINTED() returns 0: the sale has minted nothing'
  for:
  - what
- id: saleopen
  call: '0x658124187b417d1f716ba62cefb92b88bef2309e'
  data: '0xf9059832'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'isSaleEnded() returns false: the sale is still open'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-65812418, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified ERC-20 (''MyToken'', MTK): permit checks only the holder''s ECDSA signature (ERC2612InvalidSigner
    otherwise), no ERC-1271 path; approve stays direct: migration notice, INFORMATIONAL (PQ-19), down from the study''s
    LOW. The contract still holds its whole supply and its sale is open. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/compare bytecode show permit reverts ERC2612InvalidSigner unless ecrecover returns the owner, no1271 shows no 1271; approve selector present; supply/selfbal/minted back no holders yet"
  claims: "f277974cf7f9b30a6b30a67dfc12a11e24211fbb0a952ba89301afa04d3be93d"
related: []
---

## What happens

This token lets a holder approve a spender by a permit signed with ECDSA. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Nobody holds it yet: the contract keeps the whole supply and its sale has minted nothing.

## Evidence

- The [code](https://etherscan.io/address/0x658124187b417d1f716ba62cefb92b88bef2309e#code) of permit recovers the signer with ECDSA and reverts unless it equals the holder; it has no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified bytecode. permit (selector 0xd505accf) builds the EIP-712 digest (0x1901 prefix), then calls the ecrecover precompile (address 1) with all remaining gas in an OpenZeppelin-style tryRecover (s upper-bound check, zero-address check). The recovered address is compared with the owner argument; on mismatch it reverts with ERC2612InvalidSigner (0x4b800e46). There is no ERC-1271 selector (0x1626ba7e) in the code, so a holder whose account has real code cannot sign a permit. approve (0x095ea7b3) remains callable by the holder directly. State at the block: totalSupply is 1e27, the contract's own balance is 1e27, TOTAL_MINTED() is 0 and isSaleEnded() is false, so no outside holder exists yet; mint_token(address) is the payable sale entry and the owner (an EOA with nonce 2) can stop the sale.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 forwards GAS, so the change does not break it by itself.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is not upgradeable.
- Ruled out: the path being closed: the sale is open (isSaleEnded false) and permit has no pause, so holders can still appear.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
