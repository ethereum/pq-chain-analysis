---
id: sngold-0fa4c56e-signed-shortcut-lost
format: 2
title: SNGold permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fa4c56ed5a1cffb8600bea3f8141b9d009ef7e6'
  name: SNGold
  code: verified
  code_url: https://etherscan.io/address/0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8#code
  proxy_of: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  copies: 2
  family: 2b954e2544a2ad1a2a4e6ecd3ab3fb3b
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0fa4c56ed5a1cffb8600bea3f8141b9d009ef7e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  says: the proxy's EIP-1967 implementation slot points at the SNGold implementation
  for:
  - what
- id: initialized
  call: '0x0fa4c56ed5a1cffb8600bea3f8141b9d009ef7e6'
  fn: name()(string)
  args: []
  is: SNW Gold
  says: 'the proxy was initialized: its token name is set'
  for:
  - what
- id: recover
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover
  for:
  - what
- id: approve-direct
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-a
  bytecode: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-b
  bytecode: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  has: 0b135d3f
  absent: true
  says: nor the selector shifted right one bit, as some compilers emit it
  for:
  - evidence-1
  - justification
  - what
- id: pause-scope
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: contracts/SNGold.sol
  lines:
  - 46
  - 48
  has: whenNotPaused
  says: the pause flag guards token transfers, mints and burns, not approvals
  for:
  - what
- id: upgrade-gate
  source: '0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8'
  file: contracts/SNGold.sol
  lines:
  - 54
  - 56
  has: onlyRole(UPGRADER_ROLE)
  says: only an UPGRADER_ROLE holder can upgrade the proxy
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
- who: r-0fa4c56e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SNGold proxy, set up: permit ECDSA-only, approve the direct twin, live; pause covers transfers
    only. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal owner, no 1271 selector; approve direct; impl slot and initialization read; pause covers transfers only"
  claims: "56b69cc09afb3cb6c3b1c72430fc276b798df2bfb9d0d03502ea6ab3f0db268f"
related: []
---

## What happens

This token lets a holder set a spender's allowance by an ECDSA-signed permit or by calling approve directly. Permit is open at the block: its pause flag stops only transfers, not approvals. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xae29f0241cfa57f8eea615bb8916fa65a5eb6dc8#code) sets the caller's own allowance without a signature, the same act as a permit.

## Reviewer notes

### Mechanism

The proxy delegates to the SNGold implementation. permit (ERC20PermitUpgradeable, lines 47-66) requires block.timestamp <= deadline, hashes the request with the owner's next nonce (_useNonce), recovers the signer with ECDSAUpgradeable.recover (plain ecrecover, ECDSA line 169), requires signer == owner, then calls _approve, which only requires owner and spender to be non-zero (ERC20Upgradeable lines 315-325). approve (lines 141-145) and increaseAllowance do the same act for msg.sender with no signature. The pause flag guards only _beforeTokenTransfer (SNGold lines 46-52: transfers, mint, burn), not _approve, so it does not gate permit or approve. The owner compared is the argument named in the call, and each holder holds its own key. UPGRADER_ROLE can replace the implementation through UUPS upgradeTo (SNGold lines 54-58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation's runtime holds neither 0x1626ba7e nor 0x0b135d3f, and permit calls only ECDSA (lines 62-63).
- Ruled out: a pause on the signed path: whenNotPaused sits only on _beforeTokenTransfer (SNGold line 48); _approve does not call it.
- Ruled out: a rated issue: no fixed gas (ECDSA uses the ecrecover builtin with all gas) and no signature another party holds and relies on later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
