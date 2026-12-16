---
id: presalev2-feb12a82-rotate-signer-before-migrating
format: 2
title: PresaleV2 signing key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that moves to real code stops being recognised; the owner can replace the key with setWLSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  name: PresaleV2
  code: verified
  code_url: https://etherscan.io/address/0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9#code
  proxy_of: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x711af61ccaafe5679e1efe410147cc8f4ccabba1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace WLSigner with setWLSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: the implementation's contract is named PresaleV2
  has: contract PresaleV2 is
  line: 19
  for:
  - name
- id: impl
  storage: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000db62e51bb105e6d4184b5f7cffcad47177bed0e9'
  says: the EIP-1967 implementation slot holds the PresaleV2 implementation
  for:
  - proxy_of
- id: adm
  storage: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000711af61ccaafe5679e1efe410147cc8f4ccabba1'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
- id: var
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: WLSigner is the stored signer
  has: address public WLSigner;
  line: 49
  for:
  - action
  - what
- id: verify
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: the recovered address is compared with WLSigner
  has: recoverSigner(ethSignedMessageHash, signature) == WLSigner
  lines:
  - 576
  - 581
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: the signature is recovered with ecrecover
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  line: 589
  for:
  - evidence-1
  - justification
  - what
- id: buy1
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: a whitelist buy function
  has: function buyWithUSDTWL(
  line: 152
  for:
  - what
- id: buy1v
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires the signature to verify
  has: require(verifySignature(_msgSender(), tierValue, signature), "Invalid signature");
  line: 153
  for:
  - what
- id: buy1d
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires WLSaleDisabled to be false
  has: require(!WLSaleDisabled &&
  line: 155
  for:
  - what
- id: buy2
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: a whitelist buy function
  has: function buyWithEthWL(
  line: 178
  for:
  - what
- id: buy2v
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires the signature to verify
  has: require(verifySignature(_msgSender(), tierValue, signature), "Invalid signature");
  line: 179
  for:
  - what
- id: buy2d
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires WLSaleDisabled to be false
  has: require(!WLSaleDisabled &&
  line: 181
  for:
  - what
- id: buy3
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: a whitelist buy function
  has: function buyWithETHWertWL(
  line: 205
  for:
  - what
- id: buy3v
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires the signature to verify
  has: require(verifySignature(_user, tierValue, signature), "Invalid signature");
  line: 206
  for:
  - what
- id: buy3d
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: it requires WLSaleDisabled to be false
  has: require(!WLSaleDisabled &&
  line: 209
  for:
  - what
- id: disabled
  call: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  fn: WLSaleDisabled()(bool)
  is: true
  says: WLSaleDisabled reads true
  for:
  - what
- id: setter
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: contracts/ETH/PresaleV2.sol
  says: the owner can replace WLSigner
  has: function setWLSigner(address _newSigner) external onlyOwner {
  line: 602
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerchk
  source: '0xdb62e51bb105e6d4184b5f7cffcad47177bed0e9'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  says: onlyOwner requires the caller to be the owner
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  line: 56
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  fn: owner()(address)
  is: '0xfd0ce79969f4be9838e4d4b9cd0cc02646e2eb0d'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xfd0ce79969f4be9838e4d4b9cd0cc02646e2eb0d'
  is: empty
  says: the owner's account holds no code
  for:
  - what
- id: signer
  call: '0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7'
  fn: WLSigner()(address)
  is: '0xd113e3d25eb7a5f5b44567dee8de79ed205ffa81'
  says: the stored signer
  for:
  - what
- id: scode
  code: '0xd113e3d25eb7a5f5b44567dee8de79ed205ffa81'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0xd113e3d25eb7a5f5b44567dee8de79ed205ffa81'
  is: 0
  says: the stored signer's account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfeb12a82, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that moves to real code stops being recognised; the owner can replace
    the key with setWLSigner.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show ecrecover compared with WLSigner, owner-only setWLSigner, and WLSaleDisabled true; signer has no code and nonce 0."
  claims: "b6a89059ac0761878f292b38cccd2f7bf40a96f3832bda3da19001b4bb6b07fe"
related: []
---

## What happens

Whitelist buys recover a signature with ecrecover and compare it with the stored WLSigner. The owner can replace WLSigner. It reads an account with no code that has sent no transactions. WLSaleDisabled reads true, and the whitelist buys require it false.

## Evidence

- [verifySignature](https://etherscan.io/address/0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7#code) recovers with ecrecover and compares the result with WLSigner.
- [setWLSigner](https://etherscan.io/address/0xfeb12a82c3d6e14fa67a8c683bf16dd2d39db0f7#code) lets the owner replace WLSigner.

## Reviewer notes

### Mechanism

checks verify and ecrec: the recovered address is compared with WLSigner. checks buy1v, buy2v, buy3v: each whitelist buy requires it. check setter: the owner replaces WLSigner (ownerchk, owner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer state: checks signer, scode and snonce read the stored signer, its code and its nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
