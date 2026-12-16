---
id: pymetoken-f5e5ab8e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; its direct approve call is still
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  name: PymeToken
  code: verified
  code_url: https://etherscan.io/address/0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f#code
  proxy_of: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7977f01de2653ec7d848858993c1de82a5b31ce9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-hdr
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: function permit(
  says: the permit function is declared here
  line: 4198
  for:
  - what
- id: permit-whole
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA, with no other signature path in these lines
  lines:
  - 4198
  - 4217
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal owner
  line: 4214
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  line: 4216
  for:
  - evidence-1
  - what
- id: ecrecover-line
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  line: 2136
  for:
  - what
- id: approve-hdr
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the holder's direct approve is declared
  line: 3880
  for:
  - justification
  - what
- id: approve-act
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: _approve(owner, spender, amount);
  says: approve approves for the message sender
  line: 3882
  for:
  - justification
  - what
- id: dbs-hdr
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: function delegateBySig(
  says: delegateBySig is declared here
  line: 4426
  for:
  - what
- id: dbs-whole
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: ECDSAUpgradeable.recover(
  says: the whole delegateBySig body recovers its signer with ECDSA
  lines:
  - 4426
  - 4443
  for:
  - evidence-2
  - what
- id: dbs-act
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  line: 4442
  for:
  - evidence-2
  - what
- id: delegate-hdr
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: function delegate(address delegatee) public virtual override {
  says: the holder's direct delegate is declared
  line: 4419
  for:
  - what
- id: delegate-act
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates for the message sender
  line: 4420
  for:
  - what
- id: paused-hdr
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: function paused() public view virtual returns (bool) {
  says: paused is declared here
  line: 3481
  for:
  - what
- id: contract-line
  source: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  file: PymeToken.sol
  has: contract PymeToken is Initializable
  says: the contract declaration
  line: 4856
  for:
  - name
- id: no1271-bytecode
  bytecode: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  has: 1626ba7e
  absent: true
  says: the selector bytes 1626ba7e are absent from the implementation's runtime code
  for:
  - justification
- id: no1271-selector
  selector: '0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the isValidSignature selector is absent from the implementation
  for:
  - notes
- id: impl-slot
  storage: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000041cf157f737c8c5142dfe1d0faf77cbc1f69571f'
  says: the proxy holds the implementation address in its EIP-1967 slot
  for:
  - proxy_of
- id: paused-read
  call: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: valid-permit
  call: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bff6e1b07c3b22af8f626062ccf366a7103d1063e4afcc5c293efdb0090d11a2b6e1415db4cd1b50cae12137d51c8bf20145dd488e9e1e8f6e3aea6a7ae798cd1'
  is: 0x
  says: a permit with a valid signature by a throwaway key for itself and a later deadline does not revert
  for:
  - what
- id: bad-permit
  call: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bade5b0c4fc215d802bae410de5283fa071989c21372558b71179df1f41a4b02e2b9257676c601958c0122fcc57b99b7fc400663150fbc9525b9453716356f314'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit signed by another key reverts
  for:
  - notes
- id: bad-permit-stub
  call: '0xf5e5ab8efb5d5ed97653ad901bb6c8c26ba7b55a'
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001bade5b0c4fc215d802bae410de5283fa071989c21372558b71179df1f41a4b02e2b9257676c601958c0122fcc57b99b7fc400663150fbc9525b9453716356f314'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: with the owner address given code that returns the ERC-1271 magic value, the same call reverts the same
    way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf5e5ab8e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses the signed permit; its direct
    approve call is still declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit recovers via ECDSA and requires signer==owner (permit-whole/cmp/act); delegateBySig likewise (dbs-*); direct approve/delegate twins declared (approve-*, delegate-*); paused() false and a valid permit passes (live path); no ERC-1271 branch (selector absent, stub override reverts the same)."
  claims: "70eacb7a47763485ded6a3075019481218ffc9612062e44e2963d7eb119accd4"
related: []
---

## What happens

permit recovers its signer with ECDSA and approves when the signer equals the owner. delegateBySig recovers its signer with ECDSA and delegates for it. The holder's direct approve and delegate calls are declared. paused() reads false and a valid permit signature passes.

## Evidence

- [permit](https://etherscan.io/address/0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f#code) recovers the signer with ECDSA and requires it to equal the owner before it approves.
- [delegateBySig](https://etherscan.io/address/0x41cf157f737c8c5142dfe1d0faf77cbc1f69571f#code) recovers its signer with ECDSA and delegates for it.

## Reviewer notes

### Mechanism

permit-whole shows the ECDSA recovery and permit-cmp the comparison with owner; permit-act approves. dbs-whole and dbs-act show delegateBySig. The direct twins are approve-hdr/approve-act and delegate-hdr/delegate-act. valid-permit passes for a valid signature; bad-permit and bad-permit-stub revert alike, so an owner address given code that returns the magic value changes nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271-bytecode and no1271-selector read the selector absent from the implementation; bad-permit-stub differs from bad-permit only by the owner's code and reverts the same way.
- Ruled out: The pause flag on permit: paused-read reads false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
