---
id: genesiskey-7ab0963a-rotate-signer-before-migrating
format: 2
title: Signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting if its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  name: GenesisKey
  code: verified
  code_url: https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code
  proxy_of: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb9755aca7d355460f21657064ddd213ef4699e47'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: contract GenesisKey is
  says: the contract is named GenesisKey
  line: 21
  for:
  - name
- id: impl
  storage: '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  says: the proxy slot names the implementation
  for:
  - proxy_of
- id: upgrade
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: an upgrade is authorised by the owner check
  line: 91
  for:
  - admin
  - upgradeable
- id: bid
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: function publicExecuteBid(bytes32 hash, bytes memory signature) external payable nonReentrant
  says: the bid function body, with every guard it runs
  lines:
  - 280
  - 301
  for:
  - what
- id: verify
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: return signerAddress == hash.recover(signature);
  says: the stored signer is compared with the address recovered from the signature
  lines:
  - 184
  - 186
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: require(verifySignature(hash, signature) && !cancelledOrFinalized[hash]
  says: a bid runs the signature check
  line: 283
  for:
  - what
- id: saleflag
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: 'require(startPublicSale, "GEN_KEY: invalid time");'
  says: a bid requires the sale flag
  line: 284
  for:
  - what
- id: started
  call: '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  fn: startPublicSale()(bool)
  is: false
  says: the sale flag reads false
  for:
  - what
- id: setter
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the stored signer
  lines:
  - 165
  - 167
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x786ce36d036aae0e739e58f7096d3fb7e1b6963a'
  file: contracts/genesisKey/GenesisKey.sol
  has: require(msg.sender == owner
  says: the owner check compares the caller with the stored owner
  lines:
  - 65
  - 68
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  fn: owner()(address)
  is: '0xb9755aca7d355460f21657064ddd213ef4699e47'
  says: the stored owner
  for:
  - action
  - admin
  - justification
  - upgradeable
- id: ocode
  code: '0xb9755aca7d355460f21657064ddd213ef4699e47'
  is: empty
  says: the owner's account holds no code
  for:
  - action
- id: signer
  call: '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  fn: signerAddress()(address)
  is: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  says: the stored signer
  for:
  - what
- id: scode
  code: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x9efcd5075cdfb7f58c26e3fb3f22bb498c6e3174'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ab0963a0066a232c30bab2a80b315f0a82178d9'
  is: 0
  says: the ETH balance
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7ab0963a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored key stop counting if its account takes real code;
    the owner can replace the key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verify/sigcheck/saleflag (GenesisKey.sol:184-186,283-284), startPublicSale false at the proxy, setSigner onlyOwner (165-167), owner and signer EOAs with no code and nonce 0."
  claims: "bcc74462ee696736046a5c84dd831479bda9d482c9a95faf4579af4c7ec41ac1"
related: []
---

## What happens

A bid needs a signature that recovers to the stored signer. That signer's account holds no code and has sent no transaction. A signer whose account takes real code stops counting. The sale flag reads false, and a bid requires it.

## Evidence

- [The signature check](https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code) compares the stored signer with the recovered address.
- [The setter](https://etherscan.io/address/0x786ce36d036aae0e739e58f7096d3fb7e1b6963a#code) lets the owner replace that signer.

## Reviewer notes

### Mechanism

verify compares the stored signer with the recovered address; sigcheck runs it in a bid; saleflag requires the flag that started reads false; setter lets the owner read by owner replace the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signature check reads one comparison (verify); no ERC-1271 call appears in it.

### Questions

- A bid also depends on a used-hash mapping, the message value and the caller, which are inputs of the caller and not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
