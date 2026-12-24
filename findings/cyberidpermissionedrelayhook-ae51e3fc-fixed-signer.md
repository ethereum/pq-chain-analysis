---
id: cyberidpermissionedrelayhook-ae51e3fc-fixed-signer
format: 2
title: CyberID registration hook stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the registration and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  name: CyberIDPermissionedRelayHook
  project: cyber
  code: verified
  code_url: https://etherscan.io/address/0xae51e3fca50d28b0a78d0ca479e45c7be052c657#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7884f7f04f994da14302a16cf15e597e31eebecf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code until a new hook with another signer is deployed and in
  use.
evidence_level: source
checks:
- id: ecdsa
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/base/EIP712.sol
  lines:
  - 59
  - 60
  has: require(recoveredAddress == expectedSigner, "INVALID_SIGNATURE");
  says: the signature is recovered with ecrecover and must equal the expected signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: signer-arg
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  lines:
  - 96
  - 109
  has: signer,
  says: processRelay checks the request against the contract's signer
  for:
  - evidence-1
  - what
- id: immutable
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  line: 27
  has: address public immutable signer;
  says: the signer is an immutable fixed in the deployed code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  line: 72
  has: signer = _signer;
  says: the signer is set once in the constructor
  for:
  - action
  - evidence-1
  - what
- id: register
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  lines:
  - 127
  - 131
  has: ICyberID.privilegedRegister.selector
  says: on a valid signature the hook returns a call that registers the CyberID name for the signed address
  for:
  - what
- id: charge
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  lines:
  - 207
  - 221
  has: require(msg.value >= cost, "INSUFFICIENT_FUNDS");
  says: the buyer's payment covers the price, the excess is refunded and the cost is sent to the recipient in the
    same call
  for:
  - what
  - whose
- id: signer-call
  call: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  fn: signer()(address)
  is: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  says: the fixed signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  is: 299
  says: the signer's account has sent 299 transactions, so its key is live
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  is: 0
  says: the hook holds no ETH
  for:
  - justification
- id: team
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  line: 19
  has: '@author Cyber'
  says: the verified source names Cyber as its author
  for:
  - project
- id: who-sends
  source: '0xae51e3fca50d28b0a78d0ca479e45c7be052c657'
  file: 'src/periphery/CyberIDPermissionedRelayHook.sol'
  line: 81
  has: 'function processRelay('
  says: 'processRelay does not test its caller: the relay passes on the user''s own call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ae51e3fc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CyberIDPermissionedRelayHook (verified; project cyber backed by the source''s @author Cyber line):
    registrations pass only when ECDSA recovers the signer fixed as an immutable in the constructor 0x2a2e...1b82
    (no code, 299 txs), no ERC-1271; holds 0 ETH. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice).
    Whether a relayer still routes to it is open. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CyberIDPermissionedRelayHook (verified; project cyber backed by the source's @author Cyber line): registrations pass only when ECDSA recovers the signer fixed as an immutable in the constructor 0x2..."
  claims: "f11d25a5a99e13e5df2d49f8ceeab4a8e369a9bdb97503c4d47f69049cbc0fdf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the registration; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "dfe736a8e775a4604011428729f12b4a14179faf3a0cab819c871d10b57cb3fc"
related: []
---

## What happens

This hook lets a buyer register a CyberID name when a fixed signer has signed the request with ECDSA, and takes the buyer's fee in the same call. If that signer's account takes real code, every request fails until a new hook replaces it. Users can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xae51e3fca50d28b0a78d0ca479e45c7be052c657#code) sets the signer once in the constructor as an immutable and compares every recovered address with it.
- The [signer](https://etherscan.io/address/0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82) is an account without code that has sent 299 transactions.

## Reviewer notes

### Mechanism

processRelay (lines 81-133) decodes cid, to, discount and an ECDSA signature, increments nonces[to] and calls _requiresExpectedSigner (EIP712.sol lines 44-61) with the immutable signer: ecrecover of the EIP-712 digest must equal it. On a match it prices the name from the Chainlink feed, requires msg.value to cover it, refunds the excess to msgSender and sends the cost to recipient (lines 203-224), then returns calldata for privilegedRegister on the destination. The signer is set only in the constructor (line 72) and is immutable (line 27); the owner functions (rescueToken, configPrices, setFixedFee) cannot change it, and the contract is not a proxy. Under EIP-8151, ecrecover returns nothing once the signer's account has real code, so every request reverts with INVALID_SIGNATURE; nothing is left locked because payment and refund happen in the same call and the hook held 0 ETH at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _requiresExpectedSigner has only ecrecover and an equality check (EIP712.sol lines 44-61).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas, so nothing here breaks under EIP-8151 with nobody migrating.
- Ruled out: a setter for the signer: it is immutable (line 27) and set only in the constructor (line 72); the owner functions touch only prices, the fee, the recipient and rescues (lines 163-197).
- Ruled out: locked funds: the hook held 0 ETH at the block, and processRelay pays the recipient and refunds the caller within the call (lines 207-223).
- Ruled out: the signer already having code: the account had no code and nonce 299 at the block.

### Questions

- Is this hook in use on Ethereum mainnet? The explorer lists only its creation through a CREATE2 deployer (block 20,869,359), a configPrices call by the owner in the same block, and no internal value transfer to it, which would suggest processRelay has never been called through a relay gate; this needs the hook's SigUsed logs (topic 0x814323fb4c13d65fed576e0173d4b28e4c863d168e23529406c31d2445ac3ae9) from block 20,869,359 to 26,438,999, and which relay gate, if any, has it configured.
- Who holds the signer key 0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82? The source does not say; the action is written for whoever holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
