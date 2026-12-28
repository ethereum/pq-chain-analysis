---
id: bridge-67a5aa90-signer-upgrade-only
format: 2
title: Tricorn bridge deposits stop once the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the deposit and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  name: Bridge
  label: 'Tricorn V1: Proxy Bridge'
  code: verified
  code_url: https://etherscan.io/address/0x684d162a0ff24d13dd1a014dc7609d56fdd84160#code
  proxy_of: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  copies: 3
  family: 559a2e4e66b046e069231fade380d9b2
  upgradeable: 'yes'
  admin: '0xd4d47fa17ef476566f3f00d05799d9918918e730'
value:
  usd: 3695
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the bridge to trust a new signer key, or accept ERC-1271 signers, before the signer account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/signature/SignatureVerifyUpgradable.sol
  line: 190
  has: return singerAddress == ECDSA.recover(hash, signature);
  says: the signer is accepted only when ECDSA recovers its address
  for:
  - evidence-1
  - justification
  - what
- id: check-in
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/signature/SignatureVerifyUpgradable.sol
  lines:
  - 36
  - 55
  has: _signerAddress,
  says: a deposit request is verified against the stored signer and reverts with InvalidSignature otherwise
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/Bridge.sol
  lines:
  - 226
  - 231
  has: _fundsInCommonOperations(params, signature);
  says: fundsIn takes a signature and runs the common checks, which call _checkBridgeInRequest
  for:
  - what
- id: init-only
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/signature/SignatureVerifyUpgradable.sol
  line: 14
  has: function signatureVerifyInit(address systemAddress_) internal onlyInitializing {
  says: the signer setter runs only during initialisation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/signature/SignatureVerifyUpgradable.sol
  line: 19
  has: _signerAddress = systemAddress_;
  says: the one write of the signer
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the bridge is initialised, so initialisation cannot run again
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  slot: '0x97'
  is: '0x000000000000000000000028407de7fb7a42d6856ae16650be02036bb63fc16b'
  says: slot 151 holds the signer 0x407de7fb7a42d6856ae16650be02036bb63fc16b, packed with the commission percent
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x407de7fb7a42d6856ae16650be02036bb63fc16b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: owner
  call: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  fn: owner()(address)
  is: '0x407dE7fb7A42d6856Ae16650be02036bB63fC16b'
  says: the bridge's owner is the signer's account
  for:
  - whose
- id: proxy-admin
  storage: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000d4d47fa17ef476566f3f00d05799d9918918e730'
  says: the proxy's admin is the ProxyAdmin 0xd4d47fa17ef476566f3f00d05799d9918918e730
  for:
  - evidence-3
- id: pa-owner
  call: '0xd4d47fa17ef476566f3f00d05799d9918918e730'
  fn: owner()(address)
  is: '0x407dE7fb7A42d6856Ae16650be02036bB63fC16b'
  says: the ProxyAdmin is owned by the signer's account, a live key
  for:
  - action
  - evidence-3
  - justification
- id: pa-upgrade
  selector: '0xd4d47fa17ef476566f3f00d05799d9918918e730'
  fn: upgrade(address,address)
  says: the ProxyAdmin can upgrade a proxy it administers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pa-upgrade-body
  source: '0xd4d47fa17ef476566f3f00d05799d9918918e730'
  file: contracts/proxy/BridgeContractProxyAdmin.sol
  lines: [37, 38]
  has: TransparentProxy(proxy).upgradeTo(implementation);
  says: the owner-only admin function forwards the implementation change to the proxy
  for: [action, evidence-3, justification, what]
- id: proxy-upgrade
  source: '0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c'
  file: contracts/proxy/TransparentProxy.sol
  line: 47
  has: function upgradeTo(address newImplementation) external onlyAdmin {
  says: the proxy's admin can replace the bridge's code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: user-deposits
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/Bridge.sol
  line: 568
  has: This way we do not affect user deposits as long as commission pool collected separately
  says: the code keeps the commission pool apart from user deposits
  for:
  - whose
- id: payout-split
  source: '0x684d162a0ff24d13dd1a014dc7609d56fdd84160'
  file: contracts/Bridge.sol
  line: 856
  has: uint256 allowedBalance = balance - _commissionPools[token];
  says: payouts may use the balance less the operator's commission pool
  for:
  - whose
- id: "who-sends"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/Bridge.sol"
  line: 226
  has: "function fundsIn("
  says: "fundsIn takes the tokens from whoever sends it: the depositor brings the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/Bridge.sol"
  line: 404
  has: ") external onlyOwner {"
  says: "fundsOut, the payout to a user, is the owner's direct call and checks no signature"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67a5aa90, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: only the commission pools (about $345 of USDT) are the operator''s; the remaining ~$3,350
    is the bridge pool the code calls user deposits, so whose should be mixed (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Tricorn bridge (verified proxy) checks every deposit against one stored signer, by ECDSA
    only, written once at initialize with no setter; the signer is a live EOA that also owns the bridge and its
    ProxyAdmin, so an upgrade can replace the key. Re-rated LOW to INFORMATIONAL (a migration notice: it breaks
    only if the signer migrates unprepared; payouts are owner-only and need no signature). The refuter agreed with
    every sentence but showed the money is mixed: only the commission pool (about $345 of USDT) is the operator''s,
    the rest is the bridge pool of user deposits; I changed whose to mixed with source checks and resubmitted.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify compares stored _signerAddress with ECDSA.recover (line 190), its only write is onlyInitializing (line 19), and the node shows a code-less signer owning the ProxyAdmin"
  claims: "6a7591a9c694fd8c696eb0143b47c7391e4bf7e736e5d3d863e54f2981162eb3"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All deposit paths require the initialized signer via ECDSA.recover; pinned reads establish the code-free signer and its owner-controlled proxy upgrade path, with no duplicate listed."
  claims: "daf22bb0123742d433d9d4534613a247dc809babde482bd092fbf3364c4c6fb8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge users bring the key's signature and lose the deposit; the who-sends check shows the sender; only an upgrade replaces the key; nothing of theirs is locked"
  claims: "24a8cd8c628237a6004bad8d54ca0bd9893ae69c57181269e803c97a2ca55c1e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge users lose the signed deposit; payouts are the owner's direct call with no signature, shown by the exit check"
  claims: "db067f851a09ec1139740349d3c6b33c8ff96380922d1725ee9a3cc04f82f819"
related: []
---

## What happens

Each deposit into this bridge needs a signature from one signer key, checked with ECDSA. The key is set once at initialisation and no function replaces it. If that account takes real code, deposits stop until a code upgrade. Bridge users cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0x684d162a0ff24d13dd1a014dc7609d56fdd84160#code) compares the stored signer with the address ECDSA recovers; no ERC-1271 path.
- [signatureVerifyInit](https://etherscan.io/address/0x684d162a0ff24d13dd1a014dc7609d56fdd84160#code) is the only write of the signer, and it runs only during initialisation.
- The [proxy](https://etherscan.io/address/0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c#code) is upgraded by a ProxyAdmin whose owner is the signer's own account.

## Reviewer notes

### Mechanism

fundsIn and fundsInBurn call _fundsInCommonOperations, which calls _checkBridgeInRequest (Bridge.sol line 738); fundsInCircle, fundsInNative and fundsInMultiToken call the matching _check functions. Each passes the stored _signerAddress to _verify (SignatureVerifyUpgradable.sol line 190), which requires it to equal ECDSA.recover(hash, signature), and reverts with InvalidSignature otherwise. _signerAddress (slot 151, packed with the commission percent) is written only in signatureVerifyInit (line 19), which is onlyInitializing; initialize has run (slot 0 = 1) and the code has no reinitializer. At block 26,438,999 the signer is 0x407dE7fb7A42d6856Ae16650be02036bB63fC16b, an account without code, which is also the bridge's owner and the owner of the ProxyAdmin 0xd4d47fa17ef476566f3f00d05799d9918918e730 that administers the proxy. The proxy's upgradeTo is onlyAdmin, and the ProxyAdmin has upgrade(address,address). Under EIP-8151, once the signer's account holds real code, ecrecover returns nothing, recover reverts, and every deposit reverts. Payouts (fundsOut, fundsOutNative, fundsOutMint) are onlyOwner and need no signature, so the owner still moves the held funds. The owner calls the ProxyAdmin as the sender, so it can still upgrade after migrating. Amended text: bridge users need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify has none (SignatureVerifyUpgradable.sol line 190), and ECDSA.recover forwards all gas to the precompile, so the change alone breaks nothing.
- Ruled out: an unset or contract signer: slot 151 holds 0x407dE7fb7A42d6856Ae16650be02036bB63fC16b, which has no code and nonce 483 at the block.
- Ruled out: a paused or closed path: paused() is false at the block, and the owner key is live.
- Ruled out: locked funds: payouts are owner calls with no signature (Bridge.sol lines 397-407); the bridge holds about 3,645 USDT and 0.0197 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: added the check that shows the way out that needs no signature (#6011).
