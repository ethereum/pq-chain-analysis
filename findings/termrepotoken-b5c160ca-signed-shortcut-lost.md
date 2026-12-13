---
id: termrepotoken-b5c160ca-signed-shortcut-lost
format: 2
title: TermRepoToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed way to approve only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  name: TermRepoToken
  code: verified
  code_url: https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code
  proxy_of: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  copies: 129
  family: c3f55f374cbf22fbaf9c28f503f4d8e8
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  fn: name()(string)
  is: TermRepoToken
  says: the token at this address answers with the name TermRepoToken
  for:
  - what
- id: supply
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has issued no tokens at the block
  for:
  - what
- id: inherit-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: TermRepoToken.sol
  line: 28
  has: ERC20PermitUpgradeable,
  says: the token inherits the permit extension
  for:
  - what
- id: permit-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 57
  has: function permit(
  says: permit is defined in the inherited code
  for:
  - action
  - evidence-1
  - what
- id: recover-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: the allowance is set for the owner once the signer matches
  for:
  - evidence-1
- id: ecrecover-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  file: ERC20Upgradeable.sol
  lines:
  - 149
  - 151
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit function is in the code that runs here
  for:
  - what
- id: approve-sel
  selector: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  fn: approve(address,uint256)
  says: the approve function is in the code that runs here
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: impl-slot
  storage: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f'
  says: the proxy runs the implementation whose source is cited
  for:
  - evidence-1
- id: permit-live
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c37b0de1ca601412d94c2619e6da36e490f12da2582b8b0a76d52f1c584adac5b4934e2e3dd4d2861c59ed54cb4a7bb41c396e82bdf74780411a0df349b690d9a'
  is: 0x
  says: a permit signed by an ECDSA key with no code is accepted at this address
  for:
  - evidence-1
- id: permit-owner
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c37b0de1ca601412d94c2619e6da36e490f12da2582b8b0a76d52f1c584adac5b4934e2e3dd4d2861c59ed54cb4a7bb41c396e82bdf74780411a0df349b690d9a'
  reverts_with: '0x4b800e46'
  says: a signature that does not recover to the named owner is refused
  for:
  - evidence-1
  - justification
- id: minting
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  fn: mintingPaused()(bool)
  is: false
  says: minting is not paused
  for:
  - notes
- id: minter
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1faaA55844e8DC82830F62fD6C0786AE63500C60'
  is: true
  says: the paired servicer holds the minter role
  for:
  - notes
- id: cap
  call: '0xb5c160ca51ae73504d04a0aa2d5292b08673dabf'
  fn: mintExposureCap()(uint256)
  is: 10000000000000
  says: the mint allowance is 10,000,000,000,000 base units
  for:
  - notes
- id: controller
  call: '0xd902ebb8aeb832643af38f43d466a6155cd8bd5a'
  fn: termContractsPaused()(bool)
  is: false
  says: the term controller is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5c160ca, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TermRepoToken: a PQ-19 migration notice, kept. permit (ERC20PermitUpgradeable.sol:49-71) recovers
    with ECDSA and requires the signer to equal the owner; approve (ERC20Upgradeable.sol:149-151) sets the same
    allowance directly; the code holds no ERC-1271 selector in either form, and a permit call succeeds at the block.
    The token has no supply (totalSupply 0) and minting is not paused; the refuter agreed, noting only that permit-live''s
    signer carries an EIP-7702 delegation, which the card''s wording already covers.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA and requires the signer to equal the owner (ERC20PermitUpgradeable.sol:66-67) beside a direct approve (ERC20Upgradeable.sol:149-151); the code holds no ERC-1271 selector, supply is 0, and a permit call succeeds at the block."
  claims: "843ec1e258c7fd09b33761a3248fb3abfe53f24e39075b1ea7688bd485c7ecae"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: OZ permit recovers with the ecrecover precompile and requires the signer to equal the owner, no ERC-1271 selector in the 14,209-byte implementation, the EIP-1967 slot names that implementation, a fresh permit is accepted (live), and approve sets the caller's own allowance without a signature, which is what the card says remains."
  claims: "843ec1e258c7fd09b33761a3248fb3abfe53f24e39075b1ea7688bd485c7ecae"
related: []
---

## What happens

TermRepoToken lets a holder set an allowance with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The direct call stays open, so nothing is locked, and the token has no supply.

## Evidence

- [permit](https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

TermRepoToken inherits OpenZeppelin's ERC20PermitUpgradeable (TermRepoToken.sol, line 28). permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 struct hash (line 62), recovers the signer with ECDSA.recover (line 66), requires it to equal the owner named in the call (line 67) and sets the allowance (line 71). ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and reverts with ECDSAInvalidSignature when the precompile returns the zero address. Nothing on the path asks the owner's account, and no ERC-1271 selector is in the code. approve (ERC20Upgradeable.sol, line 149) sets the caller's own allowance with no signature. Under EIP-8151 the precompile returns nothing for an owner whose account holds real code, so permit reverts for that owner while approve keeps working; an EIP-7702 delegation still recovers. The proxy at this address delegates to 0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f, where the source is verified; the proxy's own state is initialized (name, domain separator, roles) and its supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 129 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit's source has no branch on the owner's code.
- Ruled out: another address's code: the proxy's implementation slot names 0xb481db29312cedc1956090d24a5b3b5fcfaa8b9f, the verified source is that address's, and calls through the proxy answer with its own state (name, domain separator, zero supply).
- Ruled out: a retired token: minting is not paused, the paired servicer holds the minter role, the term controller is not paused and the mint allowance is 10,000,000,000,000 base units, so the servicer can still mint; the token has issued none at the block.
- Ruled out: a lock rather than a notice: approve exists and sets the caller's own allowance, so the direct path stays open and nothing is locked.
- Ruled out: another signed function left out of the card: permit is the only function in this source that recovers a signature; the rest are role-gated mint, burn, pause and upgrade functions.
- Ruled out: something that fails with nobody migrating: no gas amount is fixed on the recovery path (the precompile call gets all gas) and the dossier holds no replay of this address, so nothing breaks at activation by itself.
- Ruled out: 128 other addresses run the same code; this card is about this address's own state, and they are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
