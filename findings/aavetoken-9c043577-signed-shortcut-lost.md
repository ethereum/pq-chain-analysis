---
id: aavetoken-9c043577-signed-shortcut-lost
format: 2
title: Aave token proxy holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  name: AaveToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f#code
  proxy_of: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  copies: 3
  family: 79176bac28bd52d6416b8b174327c204
  upgradeable: 'yes'
  admin: '0xda8ad436e1dfe962091d86a341e957c6a5168a9d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  says: the proxy runs the AaveToken code at 0xd1ec5d22
  for:
  - what
- id: permit-fn
  selector: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - what
- id: recover
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/token/AaveToken.sol
  line: 120
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/token/AaveToken.sol
  line: 107
  has: require(owner != address(0), "INVALID_OWNER");
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/token/AaveToken.sol
  line: 122
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/open-zeppelin/ERC20.sol
  line: 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - what
- id: approve-call
  call: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a plain address can call approve directly at the block
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '999999999999999999999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: INVALID_SIGNATURE
  says: permit with a wrong signature reverts INVALID_SIGNATURE at the block
  for:
  - notes
- id: last-init
  storage: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  slot: '0x6'
  is: '0x0'
  says: the proxy's lastInitializedRevision is zero, so the token was never initialized
  for:
  - evidence-2
  - evidence-3
  - what
- id: name-empty
  call: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  fn: name()(string)
  is: ''
  says: the token has no name at the block
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x9c0435779f5e52cec404d957c9baa6f7d674c8ba'
  data: '0xc0c53b8b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: initialize still succeeds from a plain address at the block
  for:
  - evidence-3
  - what
- id: init-src
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/token/AaveToken.sol
  lines:
  - 59
  - 63
  has: external initializer
  says: initialize is external and guarded only by the initializer modifier
  for:
  - evidence-3
  - what
- id: team
  source: '0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f'
  file: contracts/utils/VersionedInitializable.sol
  line: 16
  has: '@author Aave'
  says: the verified source names the team Aave
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9c043577, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This AaveToken proxy is uninitialized at the block (totalSupply 0, empty name, lastInitializedRevision
    0) but not locked: anyone can call initialize and its admin can upgrade it. Its permit recovers the signer with
    ECDSA and requires the owner (AaveToken.sol line 120), with no ERC-1271 selector in the implementation bytecode;
    a holder whose account takes real code loses permit while direct approve acts for msg.sender. Migration notice,
    PQ-19, INFORMATIONAL (the study''s LOW is replaced). The project aave is backed by the verified source line
    @author Aave. The fix is a notice: use approve directly once the account takes real code. Corrections to the
    author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy is uninitialized but initialize succeeds from a plain account and the admin can upgrade it, permit recovers with ECDSA and requires the owner (AaveToken.sol 120) with no ERC-1271 selector, and approve acts for msg.sender."
  claims: "1544a99e3255182aa904e70f2dbe7a0abd85335eb185d403383fc517afee911a"
related: []
---

## What happens

This Aave token proxy lets a holder approve a spender by an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. The token is not initialized: no supply or name, and anyone can still initialize it.

## Evidence

- [permit](https://etherscan.io/address/0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f#code) requires the ECDSA-recovered address to equal the owner; [approve](https://etherscan.io/address/0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f#code) sets the caller's allowance without a signature.
- The [token proxy](https://etherscan.io/address/0x9c0435779f5e52cec404d957c9baa6f7d674c8ba#readContract) has no name and no supply at the block: it was never initialized.
- Anyone can still call [initialize](https://etherscan.io/address/0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f#code) on the proxy, so the token can still be set up.

## Reviewer notes

### Mechanism

Proxy 0x9c0435779f5e52cec404d957c9baa6f7d674c8ba (EIP-1967 slot -> AaveToken 0xd1ec5d22ca2c0a47e06440bff4221c7f1f702d0f, admin 0xda8ad436e1dfe962091d86a341e957c6a5168a9d) runs AaveToken.permit (contracts/token/AaveToken.sol lines 98-123): it requires a non-zero owner (line 107) and an unexpired deadline (line 109), builds the EIP-712 digest from DOMAIN_SEPARATOR and _nonces[owner] (lines 110-118), requires owner == ecrecover(digest, v, r, s) (line 120), bumps the nonce and calls _approve(owner, spender, value) (lines 121-122). ecrecover is the Solidity builtin (no fixed gas amount), and neither ERC-1271 selector is in the runtime code; permit never asks the owner's account. Under EIP-8151 an owner whose account has real code recovers nothing, which cannot equal the non-zero owner, so permit reverts; an EIP-7702 delegation still recovers. ERC20.approve (contracts/open-zeppelin/ERC20.sol lines 136-139) calls _approve(_msgSender(), spender, amount) with no signature, so a holder keeps the act by a direct call. At block 26,438,999 the proxy was never initialized: lastInitializedRevision (slot 6) is 0, name() and symbol() are empty, totalSupply() is 0 and DOMAIN_SEPARATOR is zero. initialize (AaveToken.sol lines 59-85) is external with only the initializer modifier (VersionedInitializable.sol lines 27-35), and an eth_call of initialize from a plain address succeeds, so anyone can still set the token up; the admin can upgrade the proxy. No holder exists at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only ecrecover with the owner (AaveToken.sol line 120), and neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: permit calls the ecrecover builtin directly (AaveToken.sol line 120), which forwards all gas; nothing fails here without a holder migrating.
- Ruled out: a signature rechecked later on chain: permit checks and uses the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: another signed path: permit is the only function in AaveToken that recovers a signature; the inherited ERC20 has none.
- Ruled out: an address not in use: this is the proxy itself, not implementation code behind another proxy; it has no supply, name or holders at the block, but initialize is still open and the admin 0xda8ad436e1dfe962091d86a341e957c6a5168a9d can upgrade it, so the path is not closed for good.
- Ruled out: other copies: the row counts 3 addresses running this code; this card reads this address's own state at the block, and copies are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
