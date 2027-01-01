---
id: natgoldpresale-2920eb36-signer-upgrade-only
format: 2
title: NatGold presale's KYC key stops counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2920eb363819f5ad52819c799da609733455a6c8'
  name: NatGoldPresale
  label: 'deployed by NatGold: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b#code
  proxy_of: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  copies: 3
  family: cfa82d3ecc4200fa7888805217cf2df1
  upgradeable: 'yes'
  admin: '0x3c1363c020baaf863590e62fbdd5330864016b63'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Have the owner Safe upgrade to a replaceable KYC key before purchases reopen or the key's account takes real code."
evidence_level: source
checks:
- id: ecdsa
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 143
  has: address recovered = ECDSA.recover(digest, signature);
  says: the KYC signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 144
  has: require(recovered == kycSigner, Unauthorized());
  says: the recovered address must equal the stored kycSigner
  for:
  - evidence-1
  - justification
  - what
- id: kyc-set
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 126
  has: kycSigner = signer;
  says: initialize is the one place that writes kycSigner
  for:
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x2920eb363819f5ad52819c799da609733455a6c8'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized (version 1), so initialize cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: kyc-signer
  call: '0x2920eb363819f5ad52819c799da609733455a6c8'
  fn: kycSigner()(address)
  is: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  says: the stored KYC signer
  for:
  - notes
- id: kyc-code
  code: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  is: empty
  says: the KYC signer's account has no code at the block
  for:
  - what
- id: kyc-nonce
  nonce: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  is: 0
  says: the KYC signer has sent no transaction
  for:
  - notes
- id: phase
  call: '0x2920eb363819f5ad52819c799da609733455a6c8'
  fn: phase()(uint8)
  is: 3
  says: the presale is in phase 3, Claim
  for:
  - evidence-2
  - justification
  - what
- id: purchase-guard
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 158
  has: require(phase == Phase.Purchase, "Purchases are closed.");
  says: purchase works only in phase 0, Purchase
  for:
  - evidence-2
  - justification
  - what
- id: settle-guard
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  lines:
  - 189
  - 193
  has: phase = Phase.Settle;
  says: transitionSettle moves the phase from Purchase to Settle only
  for:
  - evidence-2
  - what
- id: phase-claim
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 274
  has: phase = Phase.Claim;
  says: fund moves the phase to Claim, its last value
  for:
  - evidence-2
  - what
- id: upgrade-auth
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 132
  has: function _authorizeUpgrade(address newImpl) view internal override onlyOwner { }
  says: only the owner can upgrade the presale's code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-fn
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 92
  - 93
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall replaces the code after the owner check
  for:
  - evidence-3
  - what
- id: owner
  call: '0x2920eb363819f5ad52819c799da609733455a6c8'
  fn: owner()(address)
  is: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  says: the owner that can upgrade
  for:
  - action
  - evidence-3
  - what
- id: threshold
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-3
  - what
- id: safe-owners
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: getOwners()(address[])
  is:
  - '0xec67421e220bc039afb079428880cd013951e0e0'
  - '0xf32ae4e92165d989b19b38b3ff34f01bb5ae8cdb'
  - '0xb53b878a679132ed42cdf37dc5de755ba887edb9'
  - '0xc9d45a438ab482d72b80bb91ac2e8490617c02fe'
  - '0x4fa8908814c127fa7c18af96f9848a36df748b65'
  says: the Safe has five owners
  for:
  - notes
- id: safe-nonce
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: nonce()(uint256)
  is: 22
  says: the Safe has executed 22 transactions, so it is live
  for:
  - evidence-3
- id: deposit
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 163
  has: usdtToken.safeTransferFrom(msg.sender, address(this), usdtAmount);
  says: purchases take the buyers' own USDT
  for:
  - whose
- id: refund
  source: '0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b'
  file: project/contracts/NatGoldPresale.sol
  line: 302
  has: natGoldToken.safeTransfer(user, totalOwed);
  says: the tokens it pays out go to the buyers
  for:
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2920eb363819f5ad52819c799da609733455a6c8'
  is: 0
  says: the presale holds no USDT
  for:
  - notes
- id: natgold-held
  call: '0x59c323346f4f62ae18289f346501389392cf5939'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2920eb363819f5ad52819c799da609733455a6c8'
  is: 0
  says: the presale holds no NatGold
  for:
  - notes
- id: "who-sends"
  source: "0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b"
  file: "project/contracts/NatGoldPresale.sol"
  line: 163
  has: "usdtToken.safeTransferFrom(msg.sender, address(this), usdtAmount);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b"
  file: "project/contracts/NatGoldPresale.sol"
  lines: [282, 284]
  has: "function claimFor(address user) external {"
  says: "bought tokens and refunds are claimed without a signature"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2920eb36, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A NatGold presale proxy: a purchase needs a KYC approval signed by the stored kycSigner, checked
    by ECDSA alone; the key has no setter, so only an upgrade by the owner, a live 3-of-5 Safe, can replace it.
    Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue: purchases stop only if the KYC key''s account
    takes real code. The sale is in its claim phase, which no function reverses, so purchases are dormant unless
    an upgrade reopens them; it holds $0. The refuter agreed; the action stays empty because who holds the KYC key
    0x45d7…b58a is not shown.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requireKyc (NatGoldPresale.sol:143-144) needs ECDSA.recover == kycSigner, written only in initialize (line 126, version 1); upgrade by live 3-of-5 Safe owner"
  claims: "cbfe348be2b525441fd850e4ea8a2098515c7e79e5faf44499e66aa1f3d45957"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Notice holds: only initialize writes kycSigner, requireKyc compares it directly, the 3-of-5 Safe owner upgrades, phase is Claim; breaks only if the key migrates; INFORMATIONAL fits."
  claims: "deef57cb5aeccaa8893aefb618437c8d081ec585ff5c6fc03361f3b6993030fd"
related: []
---

## What happens

Purchases need a KYC signature checked with ECDSA against one stored key, which only an owner upgrade can replace. If that key's account takes real code, purchases fail. Buyers cannot make it vouch. The sale is in its claim phase, so purchases are closed unless an upgrade reopens them.

## Evidence

- [requireKyc](https://etherscan.io/address/0xb0924fa60fc2b33dd01d876a14ad6637a0a1567b#code) recovers the signature with ECDSA and requires kycSigner; only initialize sets kycSigner.
- [The presale](https://etherscan.io/address/0x2920eb363819f5ad52819c799da609733455a6c8#readProxyContract) is in phase 3, claim; purchase requires phase 0, and no function sets it back.
- [The owner](https://etherscan.io/address/0x3c1363c020baaf863590e62fbdd5330864016b63) is a 3-of-5 Safe that can upgrade the presale's code.

## Reviewer notes

### Mechanism

purchase (lines 151-177) requires phase == Purchase and calls requireKyc (lines 140-149), which recovers the signer of keccak256(payload) with OpenZeppelin ECDSA.recover and requires it to equal kycSigner, then requires the payload's user to be the caller and its expiry to be in the future. kycSigner is written only in initialize (line 126); the proxy's initializer version is 1, so initialize cannot run again, and no other function writes kycSigner. Replacing the key needs upgradeToAndCall, which _authorizeUpgrade restricts to the owner, a 3-of-5 Safe 1.4.1 with 22 executed transactions. The phase only moves forward: transitionSettle needs Purchase and sets Settle (lines 189-193), runCrank sets AwaitingFunds (line 259), fund sets Claim (line 274). At the block the phase is Claim (3), so purchases are closed and only an upgrade could reopen them. claim and claimFor need no signature. The KYC key 0x45d7d402d80b108c0ca2b6581a1c092678dab58a has no code and has sent no transaction. The presale holds no USDT and no NatGold at the block. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: claimFor pays bought tokens and refunds.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path or second signer: requireKyc (lines 140-149) compares only with kycSigner and asks no contract.
- Ruled out: a setter for kycSigner: only initialize writes it (line 126), and the initializer version slot reads 1, so it cannot run again.
- Ruled out: path closed for good: the phase is Claim and no function sets it back, but the owner Safe is live (nonce 22, threshold 3) and can upgrade, so the sale is dormant, not closed for good.
- Ruled out: a direct purchase without the signature: purchase always calls requireKyc (line 160); no admin function records a purchase.
- Ruled out: a failure with nobody migrating: the recovery is OpenZeppelin ECDSA.recover through a staticcall that forwards all gas, so no fixed gas amount applies; the dossier lists no replays.
- Ruled out: the KYC key already holding real code: its code is empty at the block.
- Who holds the KYC key 0x45d7…b58a is not named by the source or the chain. The finding doesn't rest on it: a buyer sends the purchase and needs its signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
