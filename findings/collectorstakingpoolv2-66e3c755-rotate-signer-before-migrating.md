---
id: collectorstakingpoolv2-66e3c755-rotate-signer-before-migrating
format: 2
title: Harvest signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored signer stop counting if its account takes real code; the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  name: CollectorStakingPoolV2
  code: verified
  code_url: https://etherscan.io/address/0x49c8f31157c32788f58641a8d2b70447aa9967e6#code
  proxy_of: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa529c9e0a4ea973848ba7a335df2ddbed97daacf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setTrustedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 13
  has: contract CollectorStakingPoolV2 is Initializable, OwnableUpgradeable {
  says: the contract is named CollectorStakingPoolV2
  for:
  - name
- id: impl
  storage: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  says: the implementation slot holds the implementation address
  for:
  - proxy_of
  - upgradeable
- id: adminslot
  storage: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xa529c9e0a4ea973848ba7a335df2ddbed97daacf'
  says: the admin slot holds this address
  for:
  - admin
  - upgradeable
- id: decl
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 45
  has: address trustedSigner;
  says: the trusted signer is stored in the contract
  for:
  - notes
- id: sigfn
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 155
  has: function signatureVerification(
  says: signatureVerification is declared here
  for:
  - notes
- id: ecdsa
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  lines:
  - 155
  - 170
  has: return trustedSigner == ecrecover(
  says: signatureVerification compares trustedSigner with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: harvest
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 176
  has: function harvest(
  says: harvest is declared here
  for:
  - what
- id: harvestbody
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  lines:
  - 176
  - 223
  has: signatureVerification(userId, userWallets, harvestRequests, signature),
  says: harvest calls signatureVerification and requires it to return true
  for:
  - what
- id: setter
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 104
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: setTrustedSigner is owner-only and replaces trustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 49
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc1271
  bytecode: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the implementation code
  for:
  - what
- id: signerslot
  storage: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  slot: '0x68'
  is: '0xfe05ad269ea98b8544bbf8dcf81102a669b728e2'
  says: slot 0x68 of the proxy holds this address
  for:
  - what
- id: diff-pass
  call: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  fn: harvest(uint256,address[],uint256[],bytes)()
  args:
  - 1
  - - '0x00000000000000000000000000000000000000a1'
  - []
  - '0x12f964163a6f11a822c637ae258fcb46cea3827fc154681d271f996b14d26c3b4ded83618dc950bfb8ea0d70e2d0fce0e2d6153e3a2daaf5f868c31746ebc2ce1c'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x66e3c755f310e02ad6205d5d6d7ead50c922c621':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x000000000000000000000000f7a92c3da267479415c8106c5890def007a225ca'
  says: with slot 0x68 set to the address of a throwaway key, harvest accepts a signature by that key
  is: ''
  for:
  - what
- id: diff-fail
  call: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  fn: harvest(uint256,address[],uint256[],bytes)()
  args:
  - 1
  - - '0x00000000000000000000000000000000000000a1'
  - []
  - '0x26239c9ad9887cfc99f398bbd67e1c3522e885559939416b231567da2b3167d774ee26f41394c17b89284db0eccc4a3517bddae27979da850174fcadbe76118b1c'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x66e3c755f310e02ad6205d5d6d7ead50c922c621':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x000000000000000000000000f7a92c3da267479415c8106c5890def007a225ca'
  says: with the same slot value, a signature by another key reverts with the contract's message
  reverts_with: Invalid signer or signature
  for:
  - what
- id: signercode
  code: '0xfe05ad269ea98b8544bbf8dcf81102a669b728e2'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: signernonce
  nonce: '0xfe05ad269ea98b8544bbf8dcf81102a669b728e2'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: owner
  call: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  fn: owner()(address)
  is: '0xe0D4fEc206b035DC5e6a331Dc4D196b094842208'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xe0d4fec206b035dc5e6a331dc4d196b094842208'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - what
- id: setter-body
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 105
  has: trustedSigner = _trustedSigner;
  says: setTrustedSigner assigns trustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: g-next
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 116
  has: return block.timestamp >= nextIntervalTimestamp;
  says: isNextIntervalReached compares the block time with nextIntervalTimestamp
  for:
  - what
- id: g-counter
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 210
  has: intervalIdCounter < intervalId + expireAfter,
  says: harvest compares intervalIdCounter with each interval id plus expireAfter
  for:
  - what
- id: g-pay
  source: '0x49c8f31157c32788f58641a8d2b70447aa9967e6'
  file: contracts/collector-staking/CollectorStakingPoolV2.sol
  line: 222
  has: token.safeTransfer(msg.sender, totalRewards);
  says: harvest pays the caller from the pool's token balance
  for:
  - what
- id: r-counter
  call: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  fn: intervalIdCounter()(uint256)
  is: 1
  says: the interval counter reads 1
  for:
  - what
- id: r-next
  call: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  fn: nextIntervalTimestamp()(uint256)
  is: 1629885600
  says: nextIntervalTimestamp reads 1629885600
  for:
  - what
- id: r-token
  storage: '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  slot: '0x65'
  is: '0x1796ae0b0fa4862485106a0de9b654efe301d0b2'
  says: slot 0x65 holds the token address
  for:
  - what
- id: r-bal
  call: '0x1796ae0b0fa4862485106a0de9b654efe301d0b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66e3c755f310e02ad6205d5d6d7ead50c922c621'
  is: 0
  says: the pool's balance of the token in slot 0x65 reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x66e3c755, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored signer stop counting if its account takes real
    code; the owner can replace it first. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecdsa (l.155-170) compares trustedSigner with ecrecover, setter/guard (l.104-105, OZ l.49) show owner-only replacement, signer has no code and nonce 0."
  claims: "7c5bc0130b79f8c230b959df87cffdfc55f1f3189676267b0ec31f7e643c19b8"
related: []
---

## What happens

harvest needs a signature by the stored signer. That signer's account has no code and has sent no transaction. A signer with real code would stop counting. The owner can replace the signer. The interval counter reads 1, the next interval timestamp 1629885600, the pool's token balance 0.

## Evidence

- [The signature check](https://etherscan.io/address/0x49c8f31157c32788f58641a8d2b70447aa9967e6#code) compares the stored signer with the ecrecover result.
- [The setter](https://etherscan.io/address/0x49c8f31157c32788f58641a8d2b70447aa9967e6#code) lets the owner replace that signer.

## Reviewer notes

### Mechanism

harvestbody shows harvest calling signatureVerification; ecdsa shows it comparing trustedSigner with the recovered address; signerslot with diff-pass and diff-fail show slot 0x68 is the value compared. setter and guard show the owner-only replacement; owner and ownercode read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc1271: the ERC-1271 selector is absent from the implementation code.

### Questions

- Whether a harvest passes the remaining guards depends on caller inputs (the wallet list, the interval ids and rewards) and on the pool's token balance, which were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
