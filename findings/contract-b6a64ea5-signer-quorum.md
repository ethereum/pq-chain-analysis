---
id: contract-b6a64ea5-signer-quorum
format: 2
title: "Bridge verifier passes messages on nine of 15 forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Nine forged keys pass any message; the team can replace the verifiers by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb6a64ea53b835015ef2c64ce58857ee25be93827#code
  proxy_of: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbf596606c601156d6bc2b20d142bb0bf3744a7db"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the verifier to check post-quantum signatures."
evidence_level: bytecode
checks:
- id: "ecdsa"
  bytecode: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  has: "039060015afa156106d0"
  says: "the verify path calls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL) with all remaining gas"
  for: [evidence-1, what, justification, action]
- id: "quorum-call"
  call: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  data: "0x8394786f424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242420000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b543602ebd522ddd9cd644fbc01f5330ccd8c859263ca06af60ea3b29d49334d38b430487d64d428f022f313c4fc67161b51d1d88411754033b8c87ec05c2e0c1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Quorum not reach"
  says: "verify refuses fewer signatures than the minimum quorum"
  for: [what, justification, action]
- id: "quorum"
  call: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  fn: "minQuorum()(uint256)"
  is: 9
  says: "at least 9 signatures are required"
  for: [what]
- id: "set"
  call: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  fn: "getVerifiers()(address[])"
  is: ["0xfed486081560df002f640d8f061a9cd15e91805b", "0xdcd9d49eca97d4eeb37f09a25ffea505f586c525", "0x6cc0e44246dd6132ca01f0a136ddf328373d2821", "0x9f9b4b4687eb6d58923f3ab57922a12f07ade447", "0x6dbd323fd0fc542261de426055b0393d2ab187a8", "0x8ff9798131bf3e5c5c4c0675cf77444a3873c5ec", "0x5eacb33c392e391e6c9f0f19baf11d4cb02d9ba8", "0x879a9651345f0a28f5752e0c287cfd54da12e9c3", "0xce4277b14cc4ab9341637d6b33a0f4a51e7ce1a5", "0x381f23f9317cf1441251e51fac83ba7d9d107615", "0x3b1260ba8b41170b146ac801e427c2144c9fbe1b", "0x9a1e83dfad71d5531f39ee2a2a71a276a8360aa3", "0x64b59fb6f83ac980408eb697c4e0c31e4fa35c4f", "0x7db5b9ad2124e0bfe691b6a198a7c92d31a6cb7b", "0x547363d66a0319ae9d5813e48a12cf5e34be325f"]
  says: "the stored verifier set holds 15 keys"
  for: [what]
- id: "add"
  selector: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  fn: "addVerifiers(address[],uint256[])"
  says: "the code has addVerifiers"
  for: [justification]
- id: "remove"
  selector: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  fn: "removeVerifiers(address[])"
  says: "the code has removeVerifiers"
  for: [justification]
- id: "roles"
  bytecode: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  has: "6302972b0f60e41b815233600482015264010000000060248201"
  says: "changing the verifier set asks the issuer contract isAuthorized(caller, 1<<32) (and 1<<33 for removal)"
  for: [justification]
- id: "bridge-uses"
  call: "0x8094816e435b8ca77f2dfe240820c6c6ac784900"
  fn: "VERIFIER()(address)"
  is: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  says: "the bridge names this contract as its verifier"
  for: [evidence-2, what]
- id: "bridge-calls"
  bytecode: "0x8715d31d118e1aa2d73dd4511a7967fce51ef664"
  has: "638394786f60e01b"
  says: "the bridge's code calls verify(bytes32,bytes32,bytes[]) on its verifier"
  for: [evidence-2, what]
- id: "len-check"
  bytecode: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  has: "6042825103611b9b57"
  says: "the 'Invalid signature' revert follows a test that the signature is not exactly 66 (0x42) bytes long"
  for: [evidence-1, what]
- id: "random9"
  call: "0xb6a64ea53b835015ef2c64ce58857ee25be93827"
  data: "0x8394786f4242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424242424200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000004a000000000000000000000000000000000000000000000000000000000000005200000000000000000000000000000000000000000000000000000000000000042015108e57d2554b97a715438e4124552356ef63637ffd73abe03fa12e4c2bb992266abc347d21332b3df792c00840a64c1c0ba680a69f0021ed6855e76d0b5cd9c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004202a93d50434354ad072b36eb3e85f4539ff944b5dec48debb5457a2d4ab4b64c2a0517d3813ee385baa415322de3582b0e11c3039bc1e15026ad7fc33f9233ce001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004203b24556c7e9900373a8ffa46b49680ea077bba77bd2d26e8380e0d39b4ad18268143efc3659d20c2f6a454542999e4e10b9267abac36bc9fdf485580d5078dac11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042040faf25ac6dafe65f297dbe3f2f585192235e1179c06a667c4823e4ffddb0394f600fa8c00e24626dd172ccd29fc106133fb71a6464bd7bd8a810229fdc4058831b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042058848bc15c878996c9f066c713e93aaf5d24c3fdf9fd7f9b757c79adcb20cae630d7d6de78c178a38be8593810d9550ecde9bd09d2f4504f5cad333c8d6b503db1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042068901827478a649000a5f2d34349393e44b223b30512b2632a7ea0f270cd1ad4579eeb42599eb0b821772dbd300e3ccccff4748943a47873124917fc1d472d2591b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004207fa7f2b0d467369e81c35925ebccfb0297c414847dfcbf43ebd977ef0c5ba3a9b15b181b3e8dcf6ebaa409c8aebd961fc092523369a895e291c13d2d20ed1a3331b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042080a72d46d64d3da18bb32b5959951efec4f4bb8e1314888a28391834d21b0780f5bc7f2b564c4e960ce2cd0f775143b0991007f7b24d953f55505632ec4dacb001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000420915df1f9c1bfc9bb6a6d6e56ed0ae1400c6e295b99ee6e634ced5c9e16b00f9421d5535b7a64fdaf21745339c7b7c1959c33dac5604803e6a0bc69472d72f25361b000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "nine well-formed 66-byte signatures from nine random keys outside the set make verify return false, not revert"
  for: [evidence-1, what]
- id: "zero-skip"
  bytecode: "0x1449e8663a09c58d7865c502ac498f16e1c14bd8"
  has: "8051936001600160a01b03851615611b6d57"
  says: "a zero recovered address skips the member lookup"
  for: [what]
- id: "issue-now"
  call: "0xd784d2d872466af564422253d7b8a6ba4cb10792"
  data: "0x95d7955f0000000000000000000000006f48603da175056d1384339a68b0c78a7489db89000000000000000000000000000000000000000000000000000000006b2e6467000000000000000000000000000000000000000000000000000000006b2e72770000000000000000000000000000000000000000000000000000000300000000"
  from: "0x6f48603da175056d1384339a68b0c78a7489db89"
  is: "0x0000000000000000000000000000000000000003000000006b2e72776b2e6467"
  says: "the issuer's owner can issue itself the role that replaces verifiers, valid from a day later"
  for: [justification, action]
- id: "admin-issuer"
  call: "0xbf596606c601156d6bc2b20d142bb0bf3744a7db"
  fn: "SECURITY_TOKEN_ISSUER()(address)"
  is: "0xd784d2d872466af564422253d7b8a6ba4cb10792"
  says: "the proxy admin asks the same issuer contract"
  for: [justification, notes]
- id: "admin-asks"
  bytecode: "0xbf596606c601156d6bc2b20d142bb0bf3744a7db"
  has: "6302972b0f60e41b82523390820152620800006024820152"
  says: "the proxy admin calls isAuthorized(caller, 1<<19) on the issuer"
  for: [notes]
- id: "admin-now"
  call: "0xbf596606c601156d6bc2b20d142bb0bf3744a7db"
  data: "0x9623609d000000000000000000000000b6a64ea53b835015ef2c64ce58857ee25be938270000000000000000000000001449e8663a09c58d7865c502ac498f16e1c14bd800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6f48603da175056d1384339a68b0c78a7489db89"
  reverts_with: "ProxyAdmin: unauthorized"
  says: "at the block an upgrade from the issuer's owner is refused: it holds no such role yet"
  for: [notes]
- id: "issue-upgrade"
  call: "0xd784d2d872466af564422253d7b8a6ba4cb10792"
  data: "0x95d7955f0000000000000000000000006f48603da175056d1384339a68b0c78a7489db89000000000000000000000000000000000000000000000000000000006b2e6467000000000000000000000000000000000000000000000000000000006b2e72770000000000000000000000000000000000000000000000000000000000080001"
  from: "0x6f48603da175056d1384339a68b0c78a7489db89"
  is: "0x0000000000000000000000000000000000000000000800016b2e72776b2e6467"
  says: "the issuer's owner can issue itself role bits 19 and 0, valid from a day later"
  for: [justification, action, notes]
- id: "issue-other"
  call: "0xd784d2d872466af564422253d7b8a6ba4cb10792"
  data: "0x95d7955f0000000000000000000000006f48603da175056d1384339a68b0c78a7489db89000000000000000000000000000000000000000000000000000000006b2e6467000000000000000000000000000000000000000000000000000000006b2e72770000000000000000000000000000000000000000000000000000000000080001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "the same issuance from another account reverts"
  for: [notes]
- id: "issuer-owner"
  call: "0xd784d2d872466af564422253d7b8a6ba4cb10792"
  fn: "owner()(address)"
  is: "0x6f48603da175056d1384339a68b0c78a7489db89"
  says: "the issuer's owner"
  for: [notes]
- id: "issuer-owner-eoa"
  code: "0x6f48603da175056d1384339a68b0c78a7489db89"
  is: empty
  says: "the issuer's owner is an account without code"
  for: [notes]
- id: "issuer-owner-live"
  nonce: "0x6f48603da175056d1384339a68b0c78a7489db89"
  is: 27
  says: "it has sent 27 transactions"
  for: [notes]
- id: "recent"
  tx: "0xb80ac1fe0702931d745916388724ebdda24186a83c5e53de9db85e1d4ddd77d8"
  to: "0x8094816e435b8ca77f2dfe240820c6c6ac784900"
  ok: true
  says: "a call to the bridge succeeded in block 26,644,796; it recovered signatures of stored verifiers"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: verify needs 9 of the 15 stored keys (random9 fails, quorum-call reverts); the bridge names it VERIFIER; the issuer's live owner can issue itself the roles the proxy admin asks for"
  claims: "0897fd2ee9462b431e5d1c95e990a75d0214d56f17bde9f38e23589dc99f1f09"
related:
- contract-b6a64ea5-rotate-signer-before-migrating
---

## What happens

A token bridge asks this contract whether nine of its 15 stored verifiers signed a message with ECDSA. A quantum attacker who derives those keys can fake messages that make the bridge release or mint tokens.

## Evidence

- The [code](https://etherscan.io/address/0x1449e8663a09c58d7865c502ac498f16e1c14bd8#code) recovers each 66-byte signature with ecrecover; nine from keys outside the set make verify return false.
- The [bridge](https://etherscan.io/address/0x8094816e435b8ca77f2dfe240820c6c6ac784900#readProxyContract) names this contract as its VERIFIER and calls its verify function.

## Reviewer notes

### Mechanism

Unverified code. verify(hash, seed, sigs) needs minQuorum (9) signatures, derives a committee of 13 from the 15 stored verifiers, recovers each 66-byte signature over the eth-signed hash with ecrecover and counts committee members. addVerifiers and removeVerifiers need a role that the issuer contract's owner grants. A bridge call recovered the stored verifiers' signatures in block 26,644,796. The proxy admin upgrades only for an account that the same issuer authorises; its code asks for role bits 19 and 0, which nobody holds now, and the issuer's owner, an account without code that has sent 27 transactions, can issue itself both, valid a day later. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by an account the proxy admin authorises.

### Checks

- eth_getCode at block 26,700,000: 2,052 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1449e8663a09c58d7865c502ac498f16e1c14bd8
- EIP-1967 admin slot at block 26,700,000: 0xbf596606c601156d6bc2b20d142bb0bf3744a7db
- Sourcify and Etherscan for 0xb6a64ea53b835015ef2c64ce58857ee25be93827: not verified
- Sourcify and Etherscan for 0x1449e8663a09c58d7865c502ac498f16e1c14bd8: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: fewer than nine are refused.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): backed the upgrade path through the proxy admin's issuer, whose owner can grant itself the roles; MEDIUM stands.
