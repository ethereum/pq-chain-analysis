---
id: smartaccountproxy-587dc28a-signer-upgrade-only
format: 2
title: Smart account locks if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a listed bundler sends its operations, so the owner's code cannot vouch; only an upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  name: SmartAccountProxy
  code: verified
  code_url: https://etherscan.io/address/0x587dc28ae5362565abb1735b31b697fe24fc3c1a#code
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 3202
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Before the owner's account takes real code, sign an operation that upgrades the account to a new owner, or
  move the funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: slot 0 points to implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - evidence-1
  - what
- id: setuponce
  call: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the one-time setup already ran and refuses to run again
  for:
  - evidence-1
  - what
- id: owner
  call: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  fn: getOwner()(address)
  is: '0xb47cdff37bbbe6b2a6a034e312858c3ca921a1ba'
  says: the stored owner at the block
  for:
  - what
- id: owncode
  code: '0xb47cdff37bbbe6b2a6a034e312858c3ca921a1ba'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: state-changing functions require the caller to be the account itself
  for:
  - action
- id: noxfer
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nosetowner
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: setOwner(address)
  absent: true
  says: no setOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nochange
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: bundlergate
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  lines:
  - 45
  - 48
  has: VALIDATIONS.validateBundlerWhiteList(tx.origin);
  says: an operation is validated only when the transaction's sender passes the allow-list contract
  for:
  - justification
  - what
- id: validateop
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  line: 78
  has: onlyWhiteListedBundler
  says: validateUserOp carries the bundler gate
  for:
  - justification
  - what
- id: entryonly
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  line: 92
  has: ') public onlyEntryPoint {'
  says: execution is open only to the EntryPoint
  for:
  - what
- id: validations
  call: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: VALIDATIONS()(address)
  is: '0x228E505D1F21948968fB52794ea823f65053A294'
  says: the allow-list contract the implementation fixes
  for:
  - notes
- id: unrestricted
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: unrestrictedBundler()(bool)
  is: 'false'
  says: the allow-list is not open to every bundler at the block
  for:
  - justification
  - what
- id: ownernotbundler
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: validateBundlerWhiteList(address)
  args:
  - '0xb47cdff37bbbe6b2a6a034e312858c3ca921a1ba'
  reverts_with: called by illegal bundler
  says: the owner may not send the bundle itself
  for:
  - justification
  - what
- id: nomodule
  storage: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the module list holds only its sentinel, so no module can act for the account
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 node checks hold: initialize reverts, owner 0xb47c has no code, implementation uses ecrecover with no owner setter; PQ-17 covers keys replaceable only by upgrade."
  claims: "aaef92c2ac96366815d83685aac9be3c50241bae343c58f6624cad19ba97d476"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp (SmartAccountV2.sol 70-79) requires tx.origin on the allow-list, which refuses the owner and is not unrestricted; this is AGENTS.md's no-vouch case of a bundler validating a non-sender"
  claims: "11c07d7f9827fde1bc9567f3e69ab8a42adc40f0461f941ba658c7f7c86f9b51"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "11c07d7f9827fde1bc9567f3e69ab8a42adc40f0461f941ba658c7f7c86f9b51"
related: []
---

## What happens

This smart account runs an operation only when ECDSA recovers its stored owner, and only in a transaction sent by a bundler its allow-list names; the owner is not one. No function replaces the owner. If its account takes real code, its code cannot run first to vouch, and the ETH stays.

## Evidence

- [The account](https://etherscan.io/address/0x587dc28ae5362565abb1735b31b697fe24fc3c1a) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile and has no owner setter.

## Reviewer notes

### Mechanism

The proxy (SmartAccountProxy) stores its singleton in slot 0 and delegatecalls every other call to implementation 0x5147ce39..., the same implementation as the parent card's account. initialize cannot run twice. The implementation recovers the signature with ecrecover and compares it with the stored owner; transferOwnership, setOwner and changeOwner are not dispatched. Several functions need CALLER == ADDRESS, so the owner can only act by a signed call that authorizes an upgrade. validateUserOp (SmartAccountV2.sol 70-79) also requires tx.origin to pass validateBundlerWhiteList of the fixed Validations contract 0x228e505d (unverified); unrestrictedBundler is false and the owner is refused, and no module is enabled. Under the amended EIP-8151 an owner with real code would have to vouch from its own code before validation, in a transaction only an allow-listed bundler sends; warming the owner costs 3,000 gas instead of 5,900 but does not make the recovery pass.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an owner already with code: the owner has no code at the block.
- Ruled out: use of this account was not established: no check reads its recent calls.
- Ruled out: the owner bundling its own operation: validateBundlerWhiteList reverts for it at the block, and unrestrictedBundler is false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

