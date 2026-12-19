---
id: antix-6eb935f5-signed-shortcut-lost
format: 2
title: ANTIX holders who give their account real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own move to real code loses the signed permit; the direct approve still works,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  name: Antix
  code: verified
  code_url: https://etherscan.io/address/0x21f818f323edcf4631e5489921b1104772346e33#code
  proxy_of: '0x21f818f323edcf4631e5489921b1104772346e33'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd4b0fa4c84df80df234c5acf94ed52e0494fbaa8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve or delegate by a direct call before their account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: name
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: name()(string)
  is: ANTIX
  says: the proxy answers the token's name at the block
  for:
  - what
- id: supply
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: totalSupply()(uint256)
  is: 881596250833921008510304747
  says: the token has a supply at this address
  for:
  - what
- id: impl
  storage: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x21f818f323edcf4631e5489921b1104772346e33'
  says: the EIP-1967 implementation slot names the token code this proxy runs
  for:
  - what
- id: impl-supply
  call: '0x21f818f323edcf4631e5489921b1104772346e33'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation's own storage holds no supply
  for:
  - notes
- id: permit-fn
  selector: '0x21f818f323edcf4631e5489921b1104772346e33'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: recover
  source: '0x21f818f323edcf4631e5489921b1104772346e33'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: owner-check
  source: '0x21f818f323edcf4631e5489921b1104772346e33'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: the recovered address must be the owner the permit names
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x21f818f323edcf4631e5489921b1104772346e33'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-call
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0xc22592dce10bba934678c521d32ea25f9ec16ca3b2171bf275372f5487695a96'
  - '0x0f71504234307dee5467b4c00bea71760a14f5bf6f55e2c92311e89ee9e07edf'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0xc22592dce10bba934678c521d32ea25f9ec16ca3b2171bf275372f5487695a96'
  - '0x0f71504234307dee5467b4c00bea71760a14f5bf6f55e2c92311e89ee9e07edf'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: '0x4b800e46'
  says: a signature that recovers to another address is refused with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x21f818f323edcf4631e5489921b1104772346e33'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-src
  source: '0x21f818f323edcf4631e5489921b1104772346e33'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the allowance of the address that sends the call
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x21f818f323edcf4631e5489921b1104772346e33'
  fn: delegate(address)
  says: the runtime code has a direct delegate
  for:
  - what
- id: delegate-call
  call: '0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a plain account delegates by a direct call at the block
  for:
  - what
- id: delegatebysig-fn
  selector: '0x21f818f323edcf4631e5489921b1104772346e33'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has a signed vote delegation
  for:
  - what
- id: delegatebysig-src
  source: '0x21f818f323edcf4631e5489921b1104772346e33'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 177
  - 184
  has: address signer = ECDSA.recover(
  says: the signed delegation recovers its signer with ECDSA
  for:
  - what
- id: no-1271
  bytecode: '0x21f818f323edcf4631e5489921b1104772346e33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21f818f323edcf4631e5489921b1104772346e33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6eb935f5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ANTIX 0x6eb935f5, an EIP-1967 proxy whose implementation 0x21f818f3 has verified source read
    at the block: permit recovers the holder with ECDSA and requires the recovered address to be the permit owner,
    and delegateBySig recovers the same way, with neither ERC-1271 selector nor SignatureChecker in the code, so
    a holder whose account takes real code loses permit and signed delegation while approve and delegate keep the
    same acts open; nothing is locked, so the study''s LOW becomes INFORMATIONAL (PQ-19, impact liveness). A valid
    permit call succeeds on the proxy at the block and both direct calls succeed. The tool''s upgradeable yes comes
    from the EIP-1967 admin slot; that admin is a ProxyAdmin whose owner is the zero address, which changes nothing
    in this notice. One fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit and delegateBySig recover with ECDSA and require the named owner, no ERC-1271 selector is present, and direct approve and delegate succeed at the block."
  claims: "8d3c153d14b44bd6d655e87747f1bc5a7085dfba61bb2a94e37e785a2b2a7269"
related: []
---

## What happens

ANTIX is an ERC-20 token behind an upgradeable proxy. A holder approves by signing a permit; the token recovers the signer with ECDSA and requires the named owner. An account that takes real code loses permit and its signed vote delegation; approve, delegate and an EIP-7702 delegation still work.

## Evidence

- [permit](https://etherscan.io/address/0x21f818f323edcf4631e5489921b1104772346e33#code) recovers the signer with ECDSA and reverts unless it is the named owner; no ERC-1271 path asks the account.
- [approve](https://etherscan.io/address/0x21f818f323edcf4631e5489921b1104772346e33#code) sets the allowance of the address that sends it; a call from a plain account returns true at the block.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 64), reverts ERC2612InvalidSigner unless the recovered address equals the owner argument (lines 65-67), then sets the allowance with _approve (line 69). delegateBySig (VotesUpgradeable.sol, lines 166-185) recovers the same way and delegates the signer's votes; delegate (lines 158-161) does the same from the caller's address. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance. The proxy 0x6eb935f5b649fc98bc7a3079f0211f5255c8b3ea runs this code from 0x21f818f323edcf4631e5489921b1104772346e33, which its EIP-1967 slot names; the implementation's own storage is empty. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and both signed shortcuts fail; an account holding a 7702 delegation still recovers. Neither ERC-1271 selector is in the runtime code, so an account with code is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit has no branch on the owner's code.
- Ruled out: A missing direct path: approve and delegate are both in the dispatcher, and calls from a plain account at the block return true and do not revert.
- Ruled out: An unused copy: the implementation's own storage holds no supply (totalSupply 0), so the proxy is the address in use and holds the token's state.
- Ruled out: A second signed path left out of the card: permit and delegateBySig are the only functions that recover a signature, and the card covers both.
- Ruled out: A closed or dormant shortcut: permit succeeds in a call at the block with a valid ECDSA signature, so the signed path is open.
- Ruled out: Not a signature another party re-checks later: a permit is checked in the call that uses it, never afterwards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
