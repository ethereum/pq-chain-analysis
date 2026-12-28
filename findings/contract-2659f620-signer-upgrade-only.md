---
id: contract-2659f620-signer-upgrade-only
format: 2
title: 4C LABS comic mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2659f6208b53c691c8969c5f06a776f37be65e5a#code
  proxy_of: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdc4c1d5d42f829dfd4b772d3a678cfb178ee6476'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that sets a new signer key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: mintsel
  selector: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  fn: mint((string,string[],uint256,uint256,address,address,uint256),bytes)
  says: the implementation has a mint function taking a work and a signature
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  has: 7b0ca2ba3432b932bab69029b4b3b732b21026b2b9b9b0b3b29d051999
  says: the hash is wrapped with the Ethereum Signed Message prefix before recovery
  for:
  - what
- id: ecrecover
  bytecode: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  has: 60a0016020604051602081039080840390855afa15801561
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  has: 610197546001600160a01b0390811691161494
  says: the recovered address is compared with the key in storage slot 0x197
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  has: 7229b4b3b730ba3ab9329034b99032b93937b917
  says: mint reverts with 'Signature is error.' when the check fails
  for:
  - evidence-1
  - what
- id: initwrite
  bytecode: '0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  has: 61019780546001600160a01b0319166001600160a01b038416179055
  says: the signer slot 0x197 is written in initialize
  for:
  - action
  - evidence-2
  - what
- id: signer
  storage: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  slot: '0x197'
  is: '0x000000000000000000000000fd3a78dfbf87e25734d6c06fa83901c44b095d83'
  says: the stored signer key at the block
  for:
  - evidence-1
  - justification
  - what
- id: nocode
  code: '0xfd3a78dfbf87e25734d6c06fa83901c44b095d83'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: init
  call: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  data: '0x077f224a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016200000000000000000000000000000000000000000000000000000000000000'
  from: '0xdc4c1d5d42f829dfd4b772d3a678cfb178ee6476'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, even for the owner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  fn: owner()(address)
  is: '0xdc4c1d5d42f829dfd4b772d3a678cfb178ee6476'
  says: the proxy's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-owner
  call: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  data: '0x3659cfe60000000000000000000000005bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  from: '0xdc4c1d5d42f829dfd4b772d3a678cfb178ee6476'
  is: 0x
  says: the owner can call upgradeTo
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-other
  call: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  data: '0x3659cfe60000000000000000000000005bd4c5cca8e54da0d32119590d2bb327c6ab9718'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can upgrade
  for:
  - action
  - evidence-2
- id: name
  call: '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  fn: name()(string)
  is: 4C LABS
  says: the token's name on chain
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2659f6208b53c691c8969c5f06a776f37be65e5a'
  is: '0'
  says: the proxy holds no ETH
  for:
  - what
- id: "who-sends"
  tx: "0xceb28469a53c04fdd245c4bfb8dd0cdfc15895c8596aef2709a275b61ba4f0fc"
  to: "0x2659f6208b53c691c8969c5f06a776f37be65e5a"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2659f620, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 4C LABS comic NFT proxy (unverified implementation 0x5bd4…9718): mint needs an ECDSA signature
    from the key in slot 0x197, written only by initialize (already run), so only an owner upgrade can replace it;
    the owner is a live EOA (nonce 181). Mint path in use (109 tokens). Migration notice PQ-17 INFORMATIONAL, re-rated
    from HIGH. Refuter agrees. Bytecode evidence, so the card stays a candidate.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks pass: mint recovers the signer with ECDSA and compares it with the key in slot 0x197, else reverts; only initialize writes that slot and it has run; the owner can upgrade and others cannot; the signer has no code; the proxy holds 0 ETH. No other card covers this address."
  claims: "e5baa325b56f6b0623dc33dc325dd668ebfcfb654cb4d5b921233122af03e8f1"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks re-ran ok; mint needs a signature from the key set in initialize (cannot re-run); the proxy holds no ETH; only its owner's upgrade replaces the key; minters cannot make it vouch."
  claims: "ad78dbefc829d59cff0b9b3d287391a9dfd903ee4033cb7653912435c1d9f745"
related: []
---

## What happens

This 4C LABS comic NFT contract mints only with a signature from one key stored at setup. If that key's account takes real code, its signatures stop counting and mint fails. Minters cannot make it vouch; an EIP-7702 delegation keeps working. Only an upgrade replaces the key; the proxy holds no ETH.

## Evidence

- [The code](https://etherscan.io/address/0x5bd4c5cca8e54da0d32119590d2bb327c6ab9718#code) recovers the signer of a mint with ECDSA and compares it with one stored key, else reverts "Signature is error."
- The key is written only by [initialize](https://etherscan.io/address/0x2659f6208b53c691c8969c5f06a776f37be65e5a#readProxyContract), which has already run; the owner can upgrade the proxy.

## Reviewer notes

### Mechanism

The proxy (ERC1967, owner-gated UUPS upgradeTo) runs unverified code. mint(work, signature) (selector 0xd3efdb4e, dispatched to 0x1760) calls a hash routine at 0x2c5c over the work's fields, which calls a verify routine at 0x3648: it applies the Ethereum Signed Message prefix, recovers with OpenZeppelin ECDSA (the precompile called with all remaining gas at 0x4a2f), and returns true only if the recovered address is non-zero and equals storage slot 0x197 (0x36c5). mint reverts with 'Signature is error.' otherwise. Slot 0x197 is written only in initialize (0x09e0); the bytecode references slot 0x197 at these two places alone. initialize already ran (slot 5 = 1; a call reverts 'already initialized'). The stored key 0xfd3a78dfbf87e25734d6c06fa83901c44b095d83 has no code and nonce 0. The owner 0xdc4c1d5d42f829dfd4b772d3a678cfb178ee6476 is an account without code, nonce 181; an eth_call of upgradeTo from it succeeds and from another address reverts 'Ownable: caller is not the owner'. At the block the proxy has 62 comic works and 109 tokens. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, and the verify routine is recover-then-compare.
- Ruled out: a fixed gas amount to the precompile: the recovery passes GAS; the two STATICCALLs with 30,000 gas go to other addresses (interface checks), not to the precompile.
- Ruled out: a setter for the signer: slot 0x197 is written only in initialize, which cannot run again.
- Ruled out: an unused implementation: this is the proxy itself, initialized, with 62 comic works minted; the dossier lists no copies.
- Ruled out: a direct path: no other caller of the hash or verify routine; purchase, authorizeToken, setPrice and setLimit do not create works by signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
