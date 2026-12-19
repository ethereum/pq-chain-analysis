---
id: bridgeminter-8c30f306-fixed-signer
format: 2
title: Bridge mints stop if either of its two fixed keys takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; neither key can be replaced and the contract cannot
  be upgraded.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep both signing accounts free of real code; neither key can be replaced, so a new deployment is the only
  way to change them.
evidence_level: source
checks:
- id: mint
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 55
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: the bridge mints the token to the address named in the call
  for:
  - what
- id: approve-req
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 51
  has: require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver));
  says: a signature from the stored approver is required before the mint
  for:
  - evidence-1
  - evidence-3
  - what
- id: notary-req
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 52
  has: require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));
  says: a signature from the stored notary is required before the mint
  for:
  - evidence-1
  - evidence-3
  - what
- id: compare
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 67
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: the recovered address is compared with the stored key passed in
  for:
  - justification
  - what
- id: recover
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - justification
  - what
- id: ctor-write
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: both keys are written in the constructor and nowhere else
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notary-slot
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x0'
  is: '0x000000000000000000000000e5db4ef2a98d5eb3d157761ffea1b2971ec4b284'
  says: slot 0, the notary, holds 0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284
  for:
  - notes
- id: approver-slot
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x1'
  is: '0x0000000000000000000000005e86d1c2fc847ec91c48868617f36bf2430e5f4f'
  says: slot 1, the approver, holds 0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f
  for:
  - notes
- id: notary-code
  code: '0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284'
  is: empty
  says: the notary's account has no code at the block
  for:
  - action
  - what
- id: approver-code
  code: '0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f'
  is: empty
  says: the approver's account has no code at the block
  for:
  - action
  - what
- id: no-owner
  call: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner to call a setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-admin
  call: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: admin()(address)
  reverts: true
  says: the contract has no admin
  for:
  - notes
- id: no-upgrade
  selector: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-notary
  selector: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: setNotary(address)
  absent: true
  says: no function with the selector of a notary setter
  for:
  - what
- id: no-set-approver
  selector: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: setApprover(address)
  absent: true
  says: no function with the selector of an approver setter
  for:
  - what
- id: no-1271
  bytecode: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - notes
- id: gas-forward
  bytecode: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  has: 5afa
  says: the precompile is called with all gas (GAS then STATICCALL)
  for:
  - notes
- id: one-entry
  selector: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: bridge(address,uint256,bytes32,bytes32,bytes,bytes)
  says: the one external function the runtime code dispatches
  for:
  - notes
- id: no-ownership-event
  bytecode: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  has: cbe2aa772079086290469c944126fdc8e1438a556b92ebdb5044506435217f04
  absent: true
  says: the TransferOwnership event's topic is not in the code, so it is never emitted
  for:
  - notes
- id: bridging-off
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x2'
  is: '0x000000000000000000000000b10cc888cb2cce7036f4c7ecad8a57da16161338'
  says: slot 2 holds the token address with the re-entrancy flag clear
  for:
  - notes
- id: chain-slot
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000000000000000057fa'
  says: slot 3 holds chain 22522, the chain id the constructor stores
  for:
  - notes
- id: domain-slot
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x4'
  is: '0x70c662062eebb05d8956e0cac3d96edb556f1b9c0b67bc6a4d0a0a62f9ecfb2d'
  says: slot 4 holds the domain separator, where the constructor's layout puts it
  for:
  - notes
- id: used
  tx: '0xb83178400cb15adfd4e365e94cc5b355533c4b6c00ca9484a150e90fe4470b5a'
  to: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  ok: true
  says: a bridge call to this contract succeeded at block 26,373,318
  for:
  - evidence-3
- id: bridged-log
  logs: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  topic: '0x48b87fc02925b37a6aefac60c14fa9d8e9988d7dfadf262d4bd845872ca40730'
  from: 26373318
  to: 26373318
  min: 1
  has: '0x0000000000000000000000000f2de22fe4fe1b6cb786b829f1535adc8a4b0207'
  says: the contract emitted Bridged for the receiver it minted to
  for:
  - notes
- id: notary-nonce
  nonce: '0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284'
  is: 0
  says: the notary account has never sent a transaction
  for:
  - notes
- id: approver-nonce
  nonce: '0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f'
  is: 0
  says: the approver account has never sent a transaction
  for:
  - notes
- id: token-name
  call: '0xb10cc888cb2cce7036f4c7ecad8a57da16161338'
  fn: name()(string)
  is: Switch
  says: the token this bridge mints is named Switch
  for:
  - notes
- id: setter
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: approver and notary are written only in the constructor
  for:
  - notes
- id: open-submit
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  lines:
  - 43
  - 44
  has: external checkNonce(nonce){
  says: bridge has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c30f306-p17, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeMinter at 0x8c30f306, verified source: the mint needs signatures from two stored keys, the
    notary in slot 0 (0xe5db) and the approver in slot 1 (0x5e86), both written only in the constructor (lines 23-24).
    The runtime has one selector and three SSTOREs (slot 2 twice and a keccak nonce slot), setNotary, setApprover
    and upgradeTo are absent, owner() and admin() revert, and the contract is not a proxy, so neither key can be
    replaced by any function, owner or upgrade; a key whose account takes real code stops recovering and the mint
    stops for good, while an EIP-7702 delegation still works. Both key accounts are code-free at block 26,438,999
    with nonce 0, presumed live, and the bridge call of block 26,373,318 succeeded, so both signed a real mint;
    a simulated mint from the bridge succeeds and from any other address reverts, and the cited transaction''s Transfer
    log mints to the same receiver as its Bridged log. The row''s root issue moved from rotate-signer to fixed-signer;
    its sender-gas-limits transaction is a separate card and is cited nowhere on this one. The refuter agreed. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint requires a signature from the stored approver and notary, both written only in the constructor with no setter, owner or upgrade in the runtime, and both key accounts are code-free."
  claims: "390859abd73acbb744c4e164f626dd0076999002f69629af945a8b4f3577f69a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge has no caller check (bridge_minter.sol 43-44); approver and notary are written only in the constructor (23-24), with no owner, setter or upgrade (no-owner, no-upgrade)"
  claims: "8dc006190fda39f62cce6c70785c308ff75b7ea5b8e30d800dc171d81eaf43b6"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge takes any caller (open-submit, bridge_minter.sol:43) and both keys are written only in the constructor (lines 23-24) with no owner, setter or upgrade; a real mint succeeded at block 26,373,318; all 30 node checks re-ran ok at the block."
  claims: "8dc006190fda39f62cce6c70785c308ff75b7ea5b8e30d800dc171d81eaf43b6"
related: []
---

## What happens

The bridge mints its token to the named address when the stored approver and notary both sign; anyone sends the call. A key account with real code cannot vouch there, as its code does not run in that call. No setter, owner or upgrade replaces the keys, so users' mints stop. EIP-7702 still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code) requires a signature from the stored approver and from the stored notary before it mints.
- The [constructor](https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code) is the only place either key is written; the contract answers no owner call and has no upgrade function.
- [This call](https://etherscan.io/tx/0xb83178400cb15adfd4e365e94cc5b355533c4b6c00ca9484a150e90fe4470b5a) went through at block 26,373,318, so both stored keys signed it.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol line 43) checks the nonce, sets the re-entrancy flag and builds hashToVerify from the nonce, the address and the amount. It requires checkEncoding twice (51-52), once with the stored approver and once with the stored notary. checkEncoding (61-68) rebuilds the EIP-712 digest from domainSeparator and tests signer == recoverSigner (67). recoverSigner splits the 65-byte signature (70-84); tryRecover (97-113) rejects a high s and a v outside 27 and 28, calls ecrecover (108) and returns address(0) when the answer is zero. Only after both pass are nonces[nonce] = true and IMinter(tokenAddress).mint(sender, bridgedAmount) (55) reached. Both keys are written only in the constructor (23-24): notary in slot 0, approver in slot 1. Nothing else writes them (see Checks), so a new deployment is the only way to change a key. Under EIP-8151 ecrecover returns empty output for an account with real code, so tryRecover returns address(0), checkEncoding returns false and the require at 51 or 52 reverts: the mint stops for everyone; a 7702 delegation still recovers. The token is Switch (0xb10cc888). The bridge is open at the block (see Checks). Amended text: bridge takes any caller (open-submit); the key's code never runs there to vouch, and only the constructor (setter) writes the keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for a key with code: neither 1626ba7e nor 0b135d3f is in the code, and checkEncoding never asks the signer.
- Ruled out: A setter, owner or upgrade that could replace a key: both keys are written only in the constructor; owner() and admin() revert; no upgradeTo selector, no delegatecall, no selfdestruct.
- Ruled out: The keys already holding code: both are empty at the block and both have nonce 0.
- Ruled out: A path closed for good: bridging is false and nothing pauses the bridge; a real bridge call went through 65,681 blocks before the pin.
- Ruled out: A fixed or capped gas amount to the precompile: the code forwards all gas (GAS immediately before STATICCALL); senders' gas limits are a separate card.
- Ruled out: A signature another party holds and the contract rechecks later: both signatures are checked in the call that mints, so this is a notice, not a rated finding.
- Ruled out: The receiver's or the caller's own signature: the recovered addresses are compared with the two stored keys and the receiver never signs; one function, so no direct path.
- Ruled out: an owner behind the declared TransferOwnership event: its topic is absent, so nothing emits it.
- Ruled out: the sender's gas limit on the call of block 26,373,318: a separate row, not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
