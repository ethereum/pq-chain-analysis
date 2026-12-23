---
id: contract-c19cf84d-signed-shortcut-lost
format: 2
title: USDU holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the permit shortcut stops for holders whose accounts take real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  code: bytecode
  code_url: https://etherscan.io/address/0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c#code
  proxy_of: '0x79bfcbde7248cdace7c67e11572c5178b954a150'
  copies: 1
  upgradeable: 'yes'
  admin: '0x14100198942853a4bebce35e631ec9b7606d0883'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell USDU holders to approve spenders with a direct call, not a permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x79bfcbde7248cdace7c67e11572c5178b954a150'
  says: the proxy runs the implementation at 0x79bfcbde
  for:
  - notes
- id: name
  call: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  fn: name()(string)
  is: USDU
  says: the token's name is USDU
  for:
  - what
- id: permit-ok
  call: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b92aaf0bb5ff537255e0e39458b6698dbfbd38e2659dac53d71d33d7221ac9bbe4aaf20aa833b7fa38ec6266c7e205595ed82daca3e43958370ee5a11b225515e'
  is: ''
  says: a permit signed by the key of 0x7e5f4552 as owner, with a deadline far ahead, succeeds
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b92aaf0bb5ff537255e0e39458b6698dbfbd38e2659dac53d71d33d7221ac9bbe4aaf20aa833b7fa38ec6266c7e205595ed82daca3e43958370ee5a11b225515e'
  reverts_with: '0x4b800e46'
  says: 'the same signature with another owner named reverts ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x79bfcbde7248cdace7c67e11572c5178b954a150'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no1271
  bytecode: '0x79bfcbde7248cdace7c67e11572c5178b954a150'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature path
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder sets an allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-c19cf84d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: USDU proxy (supply 25e18) running the unverified implementation 0x79bfcbde: ERC-2612 permit
    via the ecrecover precompile only (no ERC-1271, all gas), shown by test calls; approve stays open. PQ-19 INFORMATIONAL,
    a candidate (bytecode evidence). Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live permit calls show the ECDSA signer must equal owner (ERC2612InvalidSigner otherwise); no ERC-1271 selector; approve returns true directly"
  claims: "ab4f3bde9dcf80f0ca2b31d9da6429053b97c3b7f62f470f207db6944985dc08"
related: []
---

## What happens

The USDU token lets a holder set an allowance by a signed permit, checked with ECDSA, or by a direct approve call. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, and approve still does.

## Evidence

- [permit](https://etherscan.io/address/0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c#code) accepts a signature only when the recovered address is the owner named in the call, and the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xc19cf84de96bec5bfe0c89de278ddc1f47d5e40c#code) sets an allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation slot names unverified code at 0x79bfcbde. That code has the OpenZeppelin ERC20Permit shape: permit(owner,spender,value,deadline,v,r,s) reverts ERC2612ExpiredSignature (0x62791302) past the deadline, recovers the EIP-712 Permit digest through the ecrecover precompile with all remaining gas (GAS then STATICCALL), and reverts ERC2612InvalidSigner (0x4b800e46) when the recovered address is not owner. A permit signed by a fresh key succeeds at the block; the same signature with another owner reverts with ERC2612InvalidSigner. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve(spender,amount) from the holder sets the same allowance and returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a pause or role gate on permit: the code has no paused() selector; the only guards before recovery are the deadline and the nonce, and a fresh-key permit succeeds at the block.
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas, not a fixed amount.
- Ruled out: who holds USDU and whether permit is used: not read; supply is 25 USDU at the block. The proxy is upgradeable by its ProxyAdmin; that does not change the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
