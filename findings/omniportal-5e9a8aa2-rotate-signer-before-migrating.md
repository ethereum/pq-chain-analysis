---
id: omniportal-5e9a8aa2-rotate-signer-before-migrating
format: 2
title: 'Money bridged through Omni''s portal locks if its validators take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a validator vouch; past a third of the power, messages stop until the proxy admin''s owner upgrades.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  name: OmniPortal
  code: verified
  code_url: https://etherscan.io/address/0x709e7db90d1960f3b000feac67f397a329327e8a#code
  proxy_of: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  copies: 2
  family: ec9bb89a670c33b6b93843273734c32f
  upgradeable: 'yes'
  admin: '0xec03e683d276845b1eab28b41ccde1615769c457'
value:
  usd: 20
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Publish a set without a validator, or upgrade the portal, before validators with a third of the power take real code.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/libraries/Quorum.sol
  line: 52
  has: return ECDSA.recover(digest, sig.signature) == sig.validatorAddr;
  says: each signature is recovered with ECDSA and must equal the validator address given
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/libraries/Quorum.sol
  line: 42
  has: votedPower += validators[sig.validatorAddr];
  says: the signer's power in the stored set is added to the vote
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/libraries/Quorum.sol
  line: 61
  has: return votedPower * uint256(denominator) > totalPower * uint256(numerator);
  says: the voted power must exceed the threshold fraction of the total
  for:
  - evidence-1
  - what
- id: num
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortalConstants.sol
  line: 12
  has: uint8 public constant XSubQuorumNumerator = 2;
  says: the threshold numerator is 2
  for:
  - evidence-1
  - what
- id: den
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortalConstants.sol
  line: 17
  has: uint8 public constant XSubQuorumDenominator = 3;
  says: the threshold denominator is 3
  for:
  - evidence-1
  - what
- id: verify
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortal.sol
  lines:
  - 189
  - 199
  has: Quorum.verify(
  says: xsubmit requires the attestation root to carry a quorum of the chosen set's signatures before executing
    messages
  for:
  - evidence-2
  - what
- id: oldset
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortal.sol
  line: 186
  has: 'require(valSetId >= _minValSet(), "OmniPortal: old val set");'
  says: sets older than the latest minus the cutoff are refused
  for:
  - action
  - what
- id: addvs
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortal.sol
  lines:
  - 380
  - 385
  has: 'require(_xmsg.sender == CChainSender, "OmniPortal: only cchain sender");'
  says: addValidatorSet runs only for a message from the consensus chain's sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: syscall
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortal.sol
  lines:
  - 281
  - 287
  has: selector == this.addValidatorSet.selector
  says: a syscall carried in a signed submission can add a validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fees
  source: '0x709e7db90d1960f3b000feac67f397a329327e8a'
  file: src/xchain/OmniPortal.sol
  lines:
  - 514
  - 519
  has: function collectFees(address to) external onlyOwner {
  says: the owner takes the collected xcall fees
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  is: '11319867073154916'
  says: the portal holds about 0.0113 ETH
  for:
  - whose
- id: paused
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: isPaused()(bool)
  is: 'false'
  says: not all actions are paused
  for:
  - notes
- id: pausedx
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: isPaused(bytes32)(bool)
  args:
  - '0xfeccba1cfc4544bf9cd83b76f36ae5c464750b6c43f682e26744ee21ec31fc1e'
  is: 'false'
  says: xsubmit is not paused for all chains
  for:
  - notes
- id: latest
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: latestValSetId()(uint64)
  is: '1677'
  says: the latest validator set is 1677
  for:
  - notes
- id: cutoff
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: xsubValsetCutoff()(uint8)
  is: '10'
  says: the 10 latest sets are accepted
  for:
  - notes
- id: owner
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: owner()(address)
  is: '0xd09dd1126385877352d24b669fd68f462200756e'
  says: the portal's owner
  for:
  - notes
- id: ownercode
  code: '0xd09dd1126385877352d24b669fd68f462200756e'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: ownernonce
  nonce: '0xd09dd1126385877352d24b669fd68f462200756e'
  is: 11
  says: the owner has a nonce of 11
  for:
  - notes
- id: power1677
  call: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  fn: valSetTotalPower(uint64)(uint64)
  args:
  - '1677'
  is: '2280340'
  says: set 1677 has a total power of 2,280,340
  for:
  - notes
- id: adminowner
  call: '0xec03e683d276845b1eab28b41ccde1615769c457'
  fn: owner()(address)
  is: '0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360'
  says: the owner of the proxy admin, which can upgrade the portal
  for:
  - notes
- id: adminownercode
  code: '0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360'
  is: empty
  says: the proxy admin's owner has no code
  for:
  - notes
- id: adminownernonce
  nonce: '0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360'
  is: 10
  says: the proxy admin's owner has a nonce of 10
  for:
  - notes
- id: tx
  tx: '0xfa8c7b5a80707b85d18332f03aaf53fc492e56e832982019663227145a5841d1'
  to: '0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1'
  ok: true
  says: a successful xsubmit to this portal
  for:
  - evidence-3
- id: "bridge-portal"
  call: "0xbbb3f5bcb1c8b0ee932efaba2fdee566b83053a5"
  fn: "portal()(address)"
  is: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  says: "Omni's token bridge names this portal"
  for:
  - what
  - notes
- id: "bridge-empty"
  call: "0x36e66fbbce51e4cd5bd3c62b637eb411b18949d4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbbb3f5bcb1c8b0ee932efaba2fdee566b83053a5"]
  is: 0
  says: "and holds no OMNI at the block"
  for:
  - notes
- id: "who-sends"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortal.sol"
  lines: [174, 178]
  has: "function xsubmit(XTypes.Submission calldata xsub)"
  says: "xsubmit has no gate on its sender"
  for:
  - what
  - justification
  - notes
- id: "x-upgrade"
  call: "0xec03e683d276845b1eab28b41ccde1615769c457"
  data: "0x9623609d0000000000000000000000005e9a8aa213c912bf54c86bf64adb8ed6a79c04d1000000000000000000000000709e7db90d1960f3b000feac67f397a329327e8a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf874…2360 calls the admin contract"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
- id: "x-upgrade-other"
  call: "0xec03e683d276845b1eab28b41ccde1615769c457"
  data: "0x9623609d0000000000000000000000005e9a8aa213c912bf54c86bf64adb8ed6a79c04d1000000000000000000000000709e7db90d1960f3b000feac67f397a329327e8a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e9a8aa2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OmniPortal proxy: incoming cross-chain messages need ECDSA signatures (OpenZeppelin 5.0.0, no
    ERC-1271) from validators with over two thirds of a recent set''s power; a new set signed by the current validators
    can drop a validator. LOW to INFORMATIONAL migration notice (PQ-17); not paused, no calls in the 90 days before
    the block. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the portal recovers validator signatures with ECDSA and needs over two thirds of power (ecdsa, power, quorum); new sets come only from signed consensus messages (addvs, syscall)"
  claims: "7e337f5fc0080b81acc9b5bf0b5c509f71c92eede3e3379cfdfff3a6fada3445"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: >2/3 quorum via ECDSA.recover; >1/3 migrating blocks messages and set updates; live proxy admin owner can upgradeTo; HIGH."
  claims: "f53e3ed9d23e458dca4456510d4e3fe1be8c9c3582c70ab6e4d47b50e4a195ab"
related: []
---

## What happens

Omni's portal executes messages from other chains, token releases among them, when validators with over two thirds of the power sign with ECDSA. If more than a third move to real code, none passes, nor a new set. Users can't make a validator vouch; only an upgrade by the admin's owner helps.

## Evidence

- The [verified source](https://etherscan.io/address/0x709e7db90d1960f3b000feac67f397a329327e8a#code) recovers each validator signature with ECDSA and needs more than two thirds of the set's power.
- A [new validator set](https://etherscan.io/address/0x709e7db90d1960f3b000feac67f397a329327e8a#code) is added only by a message from the consensus chain that the current validators sign.
- A [submission](https://etherscan.io/tx/0xfa8c7b5a80707b85d18332f03aaf53fc492e56e832982019663227145a5841d1) delivered messages through this portal with validator signatures.

## Reviewer notes

### Mechanism

xsubmit (OmniPortal.sol 174-211) requires a known validator set no older than the latest minus the cutoff, then Quorum.verify (Quorum.sol 21-48) recovers each signature with OpenZeppelin 5.0.0 ECDSA.recover, requires it to equal the validator address given, adds that address's power in the set and returns true once the voted power exceeds 2/3 of the total. A new set comes only as a syscall (lines 277-287) from the consensus chain's sender, carried in an xsubmit the current quorum signs, which calls addValidatorSet (lines 380-385). At block 26,438,999 the portal is not paused (isPaused() and isPaused(xsubmit) false), the latest set is 1677 with total power 2,280,340 and the cutoff is 10. The portal owner is an account with no code and a nonce of 11; the proxy admin contract's owner is an account with no code and a nonce of 10, and can upgrade the implementation. The 0.0113 ETH held is xcall fees, which collectFees sends to an address the owner picks. xsubmit takes any sender, who brings the validators' signatures. Omni's own token bridge 0xbbb3f5bc names this portal as its messenger; it holds no OMNI at the block, which doesn't set the rating. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the live owner prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: _isValidSig is ECDSA.recover only (Quorum.sol line 52), OpenZeppelin 5.0.0 ECDSA, no SignatureChecker.
- Ruled out: a direct path: no function other than xsubmit executes inbound messages; the owner functions (OmniPortal.sol 489-641) set offsets, limits, fees and pauses, none adds a validator set or executes a message.
- Ruled out: a fixed gas amount: the recovery is ECDSA.recover via the precompile with all gas forwarded; the scanner found no gas constant.
- Ruled out: a closed path: the portal is not paused at the block and a new validator set can still be added through a signed syscall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
