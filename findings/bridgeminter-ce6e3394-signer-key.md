---
id: bridgeminter-ce6e3394-signer-key
format: 2
title: "Bridge minter trusts two fixed keys with forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys would mint without limit; the token's owner decides which minter counts."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xce6e33945a931465f3778483688ec9a6db536330"
  name: "BridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name only a minter that checks post-quantum signatures as the token's issuer."
evidence_level: source
checks:
- id: "gate"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  lines: [51, 52]
  has: "hashToVerify,approver)); //dev: invalid signature require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));"
  says: "the bridge needs one signature recovering to the approver and one to the notary"
  for: [evidence-1, what, notes]
- id: "compare"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  line: 67
  has: "return signer == recoverSigner(messageHash, signedMessage);"
  says: "the recovered address is compared with the stored key"
  for: [evidence-1, what, justification, action, notes]
- id: "recover"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  line: 108
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovery is the precompile, given all the gas the call has"
  for: [evidence-1, what, justification, action, notes]
- id: "mint"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  line: 55
  has: "IMinter(tokenAddress).mint(sender, bridgedAmount);"
  says: "when both signatures match, it mints the bridged amount to the sender"
  for: [what, notes]
- id: "keys"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  lines: [7, 8]
  has: "address private notary; address private approver;"
  says: "the notary and the approver are stored state of this contract"
  for: [evidence-2, what, justification]
- id: "ctor"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  lines: [23, 24]
  has: "approver = _approver; notary = _notary;"
  says: "both keys are written once, in the constructor"
  for: [evidence-2, what, notes]
- id: "slot-notary"
  storage: "0xce6e33945a931465f3778483688ec9a6db536330"
  slot: 0
  is: "0x00000000000000000000000081c2481bb02b3b4c345a1e7074254b00aa0a35f3"
  says: "the notary is the account 0x81c2 at the block"
  for: [what]
- id: "slot-approver"
  storage: "0xce6e33945a931465f3778483688ec9a6db536330"
  slot: 1
  is: "0x000000000000000000000000ae77eca9ced0cb830f671ee279aef395373a15cc"
  says: "the approver is the account 0xae77 at the block"
  for: [what]
- id: "no-update"
  selector: "0xce6e33945a931465f3778483688ec9a6db536330"
  fn: "updateSigners(address,address)"
  absent: true
  says: "no function named updateSigners exists in the code"
  for: [evidence-2, what, justification]
- id: "no-set-signer"
  selector: "0xce6e33945a931465f3778483688ec9a6db536330"
  fn: "setSigner(address)"
  absent: true
  says: "no function named setSigner exists in the code"
  for: [evidence-2, what, justification]
- id: "no-set-notary"
  selector: "0xce6e33945a931465f3778483688ec9a6db536330"
  fn: "setNotary(address)"
  absent: true
  says: "no function named setNotary exists in the code"
  for: [evidence-2, what, justification]
- id: "no-set-approver"
  selector: "0xce6e33945a931465f3778483688ec9a6db536330"
  fn: "setApprover(address)"
  absent: true
  says: "no function named setApprover exists in the code"
  for: [evidence-2, what, justification]
- id: "no-owner"
  selector: "0xce6e33945a931465f3778483688ec9a6db536330"
  fn: "owner()"
  absent: true
  says: "the contract has no owner function"
  for: [what]
- id: "slot-token"
  storage: "0xce6e33945a931465f3778483688ec9a6db536330"
  slot: 2
  is: "0x000000000000000000000000f7e945fce8f19302aacc7e1418b0a0bdef89327b"
  says: "the token address is set and the re-entrancy flag packed beside it is clear"
  for: [what]
- id: "token-mint"
  source: "0xf7e945fce8f19302aacc7e1418b0a0bdef89327b"
  file: "token.sol"
  lines: [101, 103]
  has: "function mint(address to, uint256 value) external only(issuer) {"
  says: "the token mints only for the address it records as its issuer"
  for: [what, notes]
- id: "token-issuer"
  storage: "0xf7e945fce8f19302aacc7e1418b0a0bdef89327b"
  slot: 2
  is: "0x000000000000000000000008e506194dcc139dcb35eb01715906b15ba1b7b63d"
  says: "the token's issuer is 0xe506, with the token's 8 decimals packed beside it"
  for: [evidence-3, what, notes]
- id: "mint-fails"
  call: "0xf7e945fce8f19302aacc7e1418b0a0bdef89327b"
  fn: "mint(address,uint256)()"
  args: ["0x0000000000000000000000000000000000000001", 1]
  from: "0xce6e33945a931465f3778483688ec9a6db536330"
  reverts: true
  says: "a mint called from this bridge reverts"
  for: [evidence-3, what, notes]
- id: "token-owner"
  storage: "0xf7e945fce8f19302aacc7e1418b0a0bdef89327b"
  slot: 0
  is: "0x000000000000000000000000e21ec0340f39d1a5238adf6fef6177fbad13c6d1"
  says: "the token's owner is 0xe21e at the block"
  for: [what, notes]
- id: "token-set-issuer"
  source: "0xf7e945fce8f19302aacc7e1418b0a0bdef89327b"
  file: "token.sol"
  lines: [87, 89]
  has: "function setIssuer(address newIssuer) external only(owner) {"
  says: "the token's owner can name a new issuer"
  for: [what, notes]
- id: "timelock-admin"
  call: "0xe21ec0340f39d1a5238adf6fef6177fbad13c6d1"
  fn: "admin()(address)"
  is: "0x4486f28dfB9E06AB2063B85fB740cbcB07d8C9A7"
  says: "the token's owner answers admin(), a timelock with an admin"
  for: [what, notes]
- id: "timelock-delay"
  call: "0xe21ec0340f39d1a5238adf6fef6177fbad13c6d1"
  fn: "delay()(uint256)"
  is: 172800
  says: "the timelock waits two days before executing a queued call"
  for: [what, notes]
- id: "open-submit"
  source: "0xce6e33945a931465f3778483688ec9a6db536330"
  file: "bridge_minter.sol"
  lines: [43, 44]
  has: "external checkNonce(nonce){"
  says: "bridge has no caller check"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show two fixed ECDSA keys gate the mint, the token mints only for another issuer, and its timelock owner can name one; MEDIUM fits."
  claims: "ea247c87df4fe7a6943e3f3d8fbb6ca25ad296a525ecf5e5ff305fc707c142c9"
related:
- bridgeminter-ce6e3394-fixed-signer
---

## What happens

This contract mints a token for bridged transfers when two fixed keys, an approver and a notary, both sign with ECDSA. The token now takes mints from a newer copy only; its owner can name this one again. A quantum attacker who then derives both keys can mint at will.

## Evidence

- The bridge needs one signature recovering to the approver and one to the notary before it mints ([bridge_minter.sol](https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code)).
- Both keys are written once in the constructor and no function replaces them ([bridge_minter.sol](https://etherscan.io/address/0xce6e33945a931465f3778483688ec9a6db536330#code)).
- This bridge is not its token's issuer: that is [0xe506](https://etherscan.io/address/0xe506194dcc139dcb35eb01715906b15ba1b7b63d), another deployment of this code, so a mint from here reverts.

## Reviewer notes

### Mechanism

bridge() (bridge_minter.sol 43-59) requires checkEncoding for the approver and the notary (51-52); each recovers with ecrecover (108) and compares with a key set in the constructor. Then it mints. The token mints only for its issuer, another deployment of the same code, so a mint from here reverts. The token's owner, a timelock with a two-day delay, can call setIssuer. Rated MEDIUM (exposure rubric, step 3): the token's owner names the minter.

### Checks

- eth_getCode at block 26,700,000: 1,409 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xce6e33945a931465f3778483688ec9a6db536330: verified, name BridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a mint from here today: the token refuses it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the token's timelock owner names the minter.
