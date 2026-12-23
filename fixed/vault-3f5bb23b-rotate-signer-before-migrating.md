---
id: vault-3f5bb23b-rotate-signer-before-migrating
format: 2
title: XBorg Vault whitelisted deposits stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the manager, a live account, can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  name: Vault
  project: xborg
  code: verified
  code_url: https://etherscan.io/address/0x29af835268776c9a69399ba069c4a7577a2bd580#code
  proxy_of: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2120f47bc62aa4e73d1fcc37340f59f482406d90'
value:
  usd: 200
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before its account moves to real code, if a new fundraise
  is planned.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 189
  has: require(data.toEthSignedMessageHash().recover(_signature) == whitelistSigner, "WRONG_SIGNATURE");
  says: whitelistDeposit recovers the signer with ECDSA and requires it to equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: wl-only
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 197
  has: require(!fundraises[_index].whitelistEnabled, "ONLY_WHITELIST");
  says: the deposit without a signature is refused while a fundraise's whitelist is on
  for:
  - what
- id: open-check
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 397
  has: require(getFundraiseRunning(_index), "NOT_OPEN");
  says: every deposit needs the fundraise to be running
  for:
  - what
- id: create-fn
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 150
  has: function createFundraise(
  says: createFundraise opens a new fundraise
  for:
  - what
- id: create-role
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 159
  has: ) external onlyRole(MANAGER_ROLE) {
  says: createFundraise is for the manager role
  for:
  - what
- id: setter-fn
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 312
  has: function setWhitelistSigner(address _whitelistSigner) external onlyRole(MANAGER_ROLE) {
  says: setWhitelistSigner is callable by the manager role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-write
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 314
  has: whitelistSigner = _whitelistSigner;
  says: setWhitelistSigner stores the new whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: complete
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 223
  has: require(msg.sender == fundraises[_index].beneficiary || hasRole(MANAGER_ROLE, msg.sender), "NOT_ALLOWED");
  says: completeFundraise, which pays the raised funds to the beneficiary, is called by the beneficiary or the manager
    without a signature
  for:
  - whose
- id: upgrade
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 423
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: upgrades are authorised by the default admin role
  for:
  - admin
- id: author
  source: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  file: src/Vault.sol
  line: 14
  has: /// @author XBorg
  says: the verified source names XBorg as its author
  for:
  - project
  - what
- id: no1271
  bytecode: '0x29af835268776c9a69399ba069c4a7577a2bd580'
  has: 631626ba7e
  absent: true
  says: the implementation never pushes the ERC-1271 selector, so it asks no signer contract
  for:
  - what
- id: signer
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: whitelistSigner()(address)
  is: '0x2120f47BC62Aa4E73d1FCC37340f59f482406d90'
  says: the stored whitelist signer
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x2120f47bc62aa4e73d1fcc37340f59f482406d90'
  is: empty
  says: the signer account has no code today
  for:
  - justification
- id: signer-nonce
  nonce: '0x2120f47bc62aa4e73d1fcc37340f59f482406d90'
  is: 962
  says: the signer and manager account has sent 962 transactions
  for:
  - action
  - justification
  - what
- id: mgr
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x2120f47BC62Aa4E73d1FCC37340f59f482406d90'
  is: true
  says: the whitelist signer's account holds the manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgr-count
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 1
  says: the manager role has one member
  for:
  - evidence-2
- id: adminrole
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2120f47BC62Aa4E73d1FCC37340f59f482406d90'
  is: true
  says: the same account holds the default admin role
  for:
  - admin
  - evidence-2
- id: admin-member
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x2120f47bc62aa4e73d1fcc37340f59f482406d90'
  says: the default admin, who can upgrade the vault
  for:
  - admin
- id: admin-count
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - admin
  - evidence-2
- id: total
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: totalFundraises()(uint256)
  is: 1
  says: one fundraise has been created
  for:
  - evidence-2
  - what
- id: running0
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getFundraiseRunning(uint256)(bool)
  args:
  - 0
  is: false
  says: that fundraise is not running at the block
  for:
  - evidence-2
  - what
- id: successful0
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getFundraiseSuccessful(uint256)(bool)
  args:
  - 0
  is: true
  says: the fundraise reached its soft cap, so contributors cannot withdraw
  for:
  - whose
- id: completed0
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getFundraiseCompleted(uint256)(bool)
  args:
  - 0
  is: false
  says: the raised funds have not been paid to the beneficiary
  for:
  - whose
- id: contributors
  call: '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  fn: getFundraiseContributors(uint256)(address[])
  args:
  - 0
  is:
  - '0xaF12bB7C58411366d8CDD27381FF0286AE47121E'
  - '0x4E061054BD79D9Fcba181102Ea2Df6Ed236434A7'
  says: two contributors deposited into the fundraise
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf'
  is: 200000000
  says: the vault holds 200 USDC
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3f5bb23b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XBorg Vault proxy: a whitelisted deposit needs an ECDSA signature from the stored whitelistSigner;
    the manager (same live account, no code) can replace it with setWhitelistSigner. Only fundraise ended, 200 USDC
    owed to its beneficiary; a new fundraise can reopen the path. INFORMATIONAL PQ-17 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistDeposit requires an ECDSA recover equal to whitelistSigner (src/Vault.sol:189), replaceable by the live manager via setWhitelistSigner (:312-314); all node checks returned ok"
  claims: "6491d282d369ff0d935c0ebd3a90d6c301801a6ccce15d14ad8efe8cf4a7b1be"
related: []
---

## What happens

In this XBorg Vault, a whitelisted deposit needs an ECDSA signature from the stored whitelist signer. Its one fundraise has ended; the path is idle until the manager opens another. If the signer's account takes real code, these deposits fail until the manager sets a new signer.

## Evidence

- [whitelistDeposit](https://etherscan.io/address/0x29af835268776c9a69399ba069c4a7577a2bd580#code) checks an ECDSA signature against whitelistSigner; setWhitelistSigner, for the manager role, replaces it.
- The [vault](https://etherscan.io/address/0x3f5bb23bfb4801cf1176892ecab2069cbcfa2dcf#code) holds 200 USDC from its ended fundraise; one account is its whitelist signer, manager and admin.

## Reviewer notes

### Mechanism

The proxy runs Vault (EIP-1967 implementation 0x29af…d580). whitelistDeposit hashes (index, msg.sender), applies the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA and requires it to equal the stored whitelistSigner, then calls _deposit, which requires the fundraise to be running (startTime <= now <= endTime). deposit() skips the signature only when the fundraise's whitelist is off. setWhitelistSigner (MANAGER_ROLE) replaces the signer; setWhitelist (MANAGER_ROLE) can turn a fundraise's whitelist off. At the block there is one fundraise (XBG Presale, USDC, whitelist on), ended, successful and not completed; it holds 200 USDC that completeFundraise (beneficiary or manager, no signature) sends to the beneficiary. setTime refuses a fundraise that has started, so that one cannot reopen, but createFundraise (MANAGER_ROLE) can open a new one. The whitelist signer, the only MANAGER_ROLE member and the only DEFAULT_ADMIN_ROLE member (which authorises UUPS upgrades) are the same account, 0x2120…6d90, which has no code and nonce 962. Because the manager acts by direct call, that account can still rotate the signer after it moves to code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: whitelistDeposit compares the recovered address only, and the implementation's code holds no PUSH4 of 0x1626ba7e.
- Ruled out: a closed path: the one fundraise has ended and setTime refuses a started fundraise, but createFundraise lets the live manager open a new whitelisted one.
- Ruled out: an unset or code-holding key: whitelistSigner is 0x2120…6d90, an account without code and with nonce 962.
- Ruled out: stuck funds: the 200 USDC leave by completeFundraise or refundDeposit, called by the beneficiary or the manager without any signature.
- Ruled out: a direct path for the same act: deposit() works without a signature only after the manager turns the whitelist off, which is a manager decision, not the signer's.
- Ruled out: the implementation 0x29af…d580 on its own: it disables initializers in its constructor; this card is about the proxy, which holds the state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
