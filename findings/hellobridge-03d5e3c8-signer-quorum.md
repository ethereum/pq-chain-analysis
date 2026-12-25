---
id: hellobridge-03d5e3c8-signer-quorum
format: 2
title: "HELLO bridge copy pays claims on two signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys claim the tokens held; the owner can replace the signers but not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  name: "HelloBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "claim1"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 333
  has: "if (recoverSigner(ethSignedHash, signature1) != withdrawSigner1)"
  says: "the first recovered address is compared with withdrawSigner1"
  for:
  - evidence-1
  - what
- id: "claim2"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 337
  has: "if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2)"
  says: "the second recovered address is compared with withdrawSigner2"
  for:
  - evidence-1
  - what
- id: "rec"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 216
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the signature is recovered with ecrecover"
  for:
  - what
- id: "cpause"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "claimPaused()(bool)"
  is: false
  says: "claimPaused reads false"
  for:
  - what
- id: "w1"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "withdrawSigner1()(address)"
  is: "0x2B68B27f36B1c44eC6C878A83C8a3F919C1D07E0"
  says: "the first stored signer"
  for:
  - what
- id: "w2"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "withdrawSigner2()(address)"
  is: "0xC52DD6a52400763AF5673633C4887c9d643AA6a5"
  says: "the second stored signer"
  for:
  - what
- id: "set1"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 362
  has: "function setWithdrawSigner(address _withdrawSigner) external onlyOwner"
  says: "setWithdrawSigner is owner-only"
  for:
  - justification
  - action
- id: "set2"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 370
  has: "function setWithdrawSigner2(address _withdrawSigner2) external onlyOwner"
  says: "setWithdrawSigner2 is owner-only"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "owner()(address)"
  is: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
- id: "s1code"
  code: "0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  is: "empty"
  says: "the first signer has no code"
  for:
  - notes
  - justification
- id: "s2code"
  code: "0xc52dd6a52400763af5673633c4887c9d643aa6a5"
  is: "empty"
  says: "the second signer has no code"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  is: "contract"
  says: "the owner has code"
  for:
  - notes
  - justification
- id: "src-both"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  lines: [337, 350]
  has: "HELLO_TOKEN.transfer(msg.sender, netAmount);"
  says: "a claim passes only with both stored signers, then pays HELLO to the caller"
  for:
  - what
- id: "hello-held"
  call: "0x411099c0b413f4feddb10edf6a8be63bd321311c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"]
  is: "392447160000000000000000"
  says: "the bridge holds 392,447.16 HELLO"
  for:
  - what
  - notes
- id: "migrate"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 436
  has: "function migrateBridge(address bridgeAddress) external onlyOwner {"
  says: "the owner can also move the HELLO to another bridge, with no signature"
  for:
  - notes
- id: "owner-threshold"
  call: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the owner is a Safe that needs two signatures"
  for:
  - notes
  - justification
- id: "owner-nonce"
  call: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  fn: "nonce()(uint256)"
  is: "212"
  says: "the owner Safe has executed 212 transactions"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain needs both stored codeless signers (HelloBridge.sol 337); unpaused, holds 392,447 HELLO; a 2-of Safe owner replaces signers"
  claims: "a09fc93cf01c3acc80499d4c2358f9c5792a4cb112be2ef4d6d9ec5eb5d57a69"
related:
- hellobridge-03d5e3c8-rotate-signer-before-migrating
---

## What happens

This bridge pays a claim when two stored keys have signed it with ECDSA. A quantum attacker who derives both keys can claim every token the bridge holds.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code) compares each recovered address with a stored signer.

## Reviewer notes

### Mechanism

claimFromChain recovers each of two signatures with ecrecover (check rec) and compares the results with withdrawSigner1 and withdrawSigner2 (claim1, claim2). The setters are owner-only (set1, set2). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to. The path is live at the block: claims are not paused, both signers are keys without code, and the bridge holds 392,447.16 HELLO. The owner, a Safe that needs two signatures, replaces the signers and can move the HELLO out with migrateBridge.

### Checks

- eth_getCode at block 26,700,000: 6,097 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xc2285a8c0408d47e3b5e611ca3db078d51af3259
- Etherscan for 0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f: verified, name HelloBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the signers, the HELLO held and the owner Safe read at the block; MEDIUM kept (exposure rubric, step 3: a new deployment).