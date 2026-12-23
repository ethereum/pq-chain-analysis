---
id: slickswapv1-3e83b239-signed-shortcut-lost
format: 2
title: SlickSwap wallet owner loses signed requests if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner keeps direct calls for withdraw, upgrade and ownership transfer; only relayed signatures
  stop.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc'
  name: SlickSwapV1
  project: slickswap
  code: verified
  code_url: https://etherscan.io/address/0xc887be361b98b73fc5ad7f221964b1518d9e0f23#code
  proxy_of: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  copies: 7
  family: 2efa9dbd9adab437c4b9666bf0b563c4
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call withdraw, upgrade or setNextOwner directly from the owner account once it has real code; signed requests
  stop.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/contracts/Ownable.sol
  line: 62
  has: address signer = ecrecover(hash, signature.v, signature.r, signature.s);
  says: the signed path recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/contracts/Ownable.sol
  line: 67
  has: require(signer == requiredOwner, "Only owner can do that");
  says: the recovered address must equal the required owner
  for:
  - evidence-1
  - justification
  - what
- id: onlyby
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/contracts/Ownable.sol
  line: 47
  has: require(msg.sender == requiredOwner, "Only owner can do that");
  says: the direct path accepts a call from the owner address itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-withdraw
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/SlickSwapV1.sol
  line: 132
  has: onlySignedBy(_owner, keccak256(abi.encodePacked(to, token, amount, fee)), signature)
  says: withdraw by signature requires the owner's ECDSA signature
  for:
  - evidence-1
  - what
- id: direct-withdraw
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/SlickSwapV1.sol
  line: 116
  has: function withdraw(address to, address token, uint256 amount) external onlyBy(_owner)
  says: the owner can withdraw by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-upgrade
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/SlickSwapV1.sol
  lines:
  - 73
  - 74
  has: function upgrade() external onlyBy(_owner) {
  says: the owner can upgrade the wallet by a direct call
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: direct-owner
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/contracts/Ownable.sol
  line: 82
  has: function setNextOwner(address nextOwner) public onlyBy(_owner) {
  says: the owner can propose a new owner by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wallet
  source: '0xc887be361b98b73fc5ad7f221964b1518d9e0f23'
  file: src/SlickSwapV1.sol
  lines:
  - 19
  - 21
  has: deposit and hold Ether and ERC-20 tokens
  says: the wallet holds its owner's Ether and tokens
  for:
  - whose
- id: owner
  storage: '0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc'
  slot: '0x0'
  is: '0x000000000000000000000000e11b14ee614c3bc7943b25d89bae9fc784dc481e'
  says: the owner is set at the block (slot 0, nonce 0)
  for:
  - evidence-3
  - upgradeable
  - what
- id: owner-code
  code: '0xe11b14ee614c3bc7943b25d89bae9fc784dc481e'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: upgrade-slot
  storage: '0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c887be361b98b73fc5ad7f221964b1518d9e0f23'
  says: the proxy runs SlickSwapV1 from its EIP-1967 slot, which upgrade() rewrites
  for:
  - upgradeable
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc'
  is: '0'
  says: the wallet holds no ETH at the block
  for:
  - what
- id: team
  source: "0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc"
  file: "src/SlickSwapProxy.sol"
  line: 5
  has: 'SlickSwap Proxy'
  says: 'the proxy''s verified source names SlickSwap'
  for: [notes]
- id: team-line
  source: "0x3e83b239e36017967c4c8a04be95d8ff4ce5dbbc"
  file: src/SlickSwapProxy.sol
  line: 12
  has: "contract SlickSwapProxy {"
  says: the verified source names the proxy SlickSwap
  for: [project]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3e83b239, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SlickSwapV1 wallet in use (verified): every signed function (withdraw, upgrade, setNextOwner) has
    a direct twin that checks only the caller, so the owner loses only the signed shortcuts if its account takes
    real code: signed-shortcut-lost, INFORMATIONAL PQ-19, not signer-upgrade-only HIGH. setNextOwner and acceptNextOwner
    also replace the owner. Holds 0 ETH; _lastNonce 0. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks pass against verified SlickSwapV1: the signed withdraw compares ecrecover with the owner, and withdraw, upgrade and setNextOwner also run on a direct owner call; the owner has no code; the wallet holds 0 ETH. No other card covers this address."
  claims: "2d4b2c9ce376a1137e76f05f1b76df119fed2b13260f39a9871e0428ee98d29c"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "95384050222637aa9c37a345e043c2ecab43ebb0bdc78505e8c0d211d44bcf1f"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's signed request is re-checked by the implementation; the verified source names the proxy SlickSwap, which backs the project"
  claims: "ae3e7c3ec05a160544712ba8603463dd3cbe19f0477a2d8477f13d021b8de89c"
related: []
---

## What happens

This SlickSwap wallet lets its owner withdraw, upgrade or hand over ownership by a direct call or by an ECDSA signature someone else submits. If the owner's account takes real code, the signed path stops and direct calls still work; an EIP-7702 delegation keeps signing. It holds no ETH.

## Evidence

- [Signed withdraw](https://etherscan.io/address/0xc887be361b98b73fc5ad7f221964b1518d9e0f23#code) recovers the signer with ecrecover and requires it to equal the stored owner.
- [withdraw, upgrade and setNextOwner](https://etherscan.io/address/0xc887be361b98b73fc5ad7f221964b1518d9e0f23#code) also run on a direct call from the owner, with no signature.
- The [owner](https://etherscan.io/address/0xe11b14ee614c3bc7943b25d89bae9fc784dc481e) is an account without code.

## Reviewer notes

### Mechanism

The proxy delegates every call to SlickSwapV1 (EIP-1967 slot holds 0xc887...). onlySignedBy (Ownable.sol 58-73) hashes this address, the arguments and a nonce, recovers the signer with ecrecover and requires it to equal _owner (or _nextOwner for acceptNextOwner). The signed overloads are withdraw(to,token,amount,fee,sig), upgrade(sig), setNextOwner(next,sig) and acceptNextOwner(sig). Each has a twin guarded by onlyBy (msg.sender == owner): withdraw(to,token,amount) at line 116, upgrade() at 73, setNextOwner(next) at 82, acceptNextOwner() at 101. So an owner whose account takes real code loses the relayed path and still acts by calling the wallet from that account. _owner (slot 0) is 0xe11b14ee..., an account without code; _lastNonce is 0, so no signed request has been accepted here; _nextOwner is unset.

### Checks

- Team: line 5 of src/SlickSwapProxy.sol in the verified source reads "SlickSwap Proxy".
- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: signer-upgrade-only: the owner is not replaceable only by an upgrade; setNextOwner and acceptNextOwner replace it (Ownable.sol 82-112), and every signed act has a direct twin.
- Ruled out: an ERC-1271 path for an owner with code: onlySignedBy has none (Ownable.sol 58-73), but the direct onlyBy functions cover the same acts.
- Ruled out: a fixed gas amount: the modifier calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy and was initialized with an owner (slot 0 set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team slickswap confirmed from the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
