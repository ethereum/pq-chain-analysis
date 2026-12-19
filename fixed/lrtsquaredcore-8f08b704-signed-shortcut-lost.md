---
id: lrtsquaredcore-8f08b704-signed-shortcut-lost
format: 2
title: KING holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  name: LRTSquaredCore
  code: verified
  code_url: https://etherscan.io/address/0x1cb489ef513e1cc35c4657c91853a2e6ff1957de#code
  proxy_of: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 191742
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell KING holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001cb489ef513e1cc35c4657c91853a2e6ff1957de'
  says: this proxy runs the LRTSquaredCore implementation 0x1cb489ef513e1cc35c4657c91853a2e6ff1957de
  for:
  - what
- id: inherit
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: src/LRTSquared/LRTSquaredStorage.sol
  lines:
  - 28
  - 34
  has: ERC20PermitUpgradeable,
  says: the vault's share token inherits OpenZeppelin's ERC20 permit
  for:
  - what
- id: permit-body
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit sets an allowance from a holder's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve from a plain account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: symbol()(string)
  is: KING
  says: the share token's symbol is KING
  for:
  - what
- id: name
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: name()(string)
  is: King Protocol
  says: the share token's name is King Protocol
  for:
  - notes
- id: supply
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: totalSupply()(uint256)
  is: '5155329620975009847349'
  says: '5,155.33 KING are in circulation: the token is in use here'
  for:
  - what
  - whose
- id: mint
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: src/LRTSquared/LRTSquaredCore.sol
  line: 219
  has: _mint(recipientForMintedShare, shareToMint);
  says: deposits mint KING to the depositor's chosen recipient
  for:
  - whose
- id: redeem
  source: '0x1cb489ef513e1cc35c4657c91853a2e6ff1957de'
  file: src/LRTSquared/LRTSquaredCore.sol
  lines:
  - 56
  - 68
  has: function redeem(uint256 vaultShares) external {
  says: a holder redeems its own KING by a direct call, without a signature
  for:
  - notes
- id: governor
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: governor()(address)
  is: '0xf46d3734564ef9a5a16fc3b1216831a28f78e2b5'
  says: the governor that can upgrade the code is 0xf46d3734564ef9a5a16fc3b1216831a28f78e2b5
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  is: '106172532597597985364'
  says: the vault holds 106.17 WETH
  for:
  - notes
- id: paused
  call: '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
- id: ethfi
  call: '0xfe0c30065b384f05761f15d0cc899d4f9f9cc0eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  is: '163692927676563472862558'
  says: the vault holds 163,692.93 ETHFI
  for:
  - notes
- id: eigen
  call: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f08b70456eb22f6109f57b8fafe862ed28e6040'
  is: '3646976463068517298095713'
  says: the vault holds 3,646,976.46 EIGEN
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f08b704, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: LRTSquaredCore proxy (King Protocol, KING; governor Safe 0xf46d...e2b5).
    The only signature check is OpenZeppelin permit on KING (ECDSA == owner, no ERC-1271 in core or admin implementation);
    approve does the same act (simulated); not paused. INFORMATIONAL PQ-19, liveness. Holds 106.17 WETH plus unpriced
    EIGEN/ETHFI for 5,155.33 KING holders, who redeem directly (users''). Refuter agreed with no objection.'
related: []
---

## What happens

KING, this vault's share token, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1cb489ef513e1cc35c4657c91853a2e6ff1957de#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1cb489ef513e1cc35c4657c91853a2e6ff1957de#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

UUPS proxy (EIP-1967) of LRTSquaredCore 0x1cb489ef513e1cc35c4657c91853a2e6ff1957de; LRTSquaredStorage inherits ERC20PermitUpgradeable, so the vault's share token KING (King Protocol, 18 decimals, supply 5,155.33) has OpenZeppelin permit: the digest is built with the holder's nonce, ECDSA.recover (all gas to the precompile; a zero result reverts) must return the holder named in the call, then the allowance is set. approve sets the caller's own allowance. No other function in the source recovers a signature; deposit (depositors only), redeem and transfers are direct calls. Under EIP-8151 a holder whose account has real code recovers to no address, so its permit signatures are refused; a delegated account still recovers. Upgrades need the governor 0xf46d3734564ef9a5a16fc3b1216831a28f78e2b5 (_authorizeUpgrade onlyGovernor), a Safe proxy with 8 owners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither isValidSignature selector is in the implementation's code; permit has no code branch.
- Ruled out: direct-path: approve exists and a call from a plain account returns true at the block, so the act stays open without a signature (this is the signed-shortcut root issue, not a key to rotate).
- Ruled out: other signed paths: only permit recovers a signature; redeem, transfer and deposit need no signature.
- Ruled out: unused-implementation: this is the proxy in use (paused false, supply 5,155.33 KING); its implementation 0x1cb489ef513e1cc35c4657c91853a2e6ff1957de was removed as code only. No other card covers this address.
- Ruled out: value: at the block the vault holds 106.17 WETH, 163,692.93 ETHFI and 3,646,976.46 EIGEN; the tool's $191,742 counts two priced tokens. The assets belong to KING holders; permit only touches KING allowances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
