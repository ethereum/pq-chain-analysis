---
id: bridgeeth-9bf2c764-rotate-signer-before-migrating
format: 2
title: ETH-EKTA bridge signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the admin-role Safe can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xb7519025a58d7046a8a0e38d99d525be0b657666#code
  proxy_of: '0xb7519025a58d7046a8a0e38d99d525be0b657666'
  copies: 2
  family: bbacfd6eb95af8eb5025702609d8a941
  upgradeable: 'yes'
  admin: '0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with updateAdminAddress from the admin-role Safe before the current signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb7519025a58d7046a8a0e38d99d525be0b657666'
  file: /home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol
  lines:
  - 356
  - 360
  has: .recover(signature) == admin;
  says: the signature is recovered with ECDSA and compared with the stored admin address
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xb7519025a58d7046a8a0e38d99d525be0b657666'
  file: /home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol
  line: 190
  has: 'require(_verify(abi.encodePacked(user, amount, nonce, "ETH_WITHDRAW", _ethToken, _ektaToken), signature),
    "Bridge: Invalid signature");'
  says: withdraw requires the signer's signature before paying out
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xb7519025a58d7046a8a0e38d99d525be0b657666'
  file: /home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol
  lines:
  - 262
  - 266
  has: function updateAdminAddress(address _admin) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the DEFAULT_ADMIN_ROLE holder replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  fn: admin()(address)
  is: '0x2fa49eb88b9c0a93dd62fc7bd7fb4b3195ac24e7'
  says: the stored signer at the block
  for:
  - what
- id: signereoa
  code: '0x2fa49eb88b9c0a93dd62fc7bd7fb4b3195ac24e7'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: saferole
  call: '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for:
  - action
  - evidence-2
- id: unpaused
  call: '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: ekta
  call: '0x2f75113b13d136f861d212fa9b572f2c79ac81c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c'
  is: 0
  says: the bridge holds no EKTA v2
  for:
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
- who: r-9bf2c764, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: BridgeETH''s two withdrawal functions check one stored signer with plain
    ECDSA (no ERC-1271); a 3-of-4 Safe holding the admin role can replace it with updateAdminAddress.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (BridgeEth.sol:356-360) compares ECDSA recovery with stored admin, an EOA; updateAdminAddress (262-266) is held by a live 3-of-4 Safe 1.3.0, also owner()"
  claims: "2ed03b4ca4061c2efecc8fbf3e35ec17b470d09ccd43a2e28bc1bb8b05a630cd"
related: []
---

## What happens

This ETH-EKTA bridge pays withdrawals only when one stored signer key signs them with ECDSA. If that key's account moves to real code, withdrawals stop until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c#code) recovers each withdrawal signature with ECDSA and compares it with the stored signer.
- updateAdminAddress replaces the signer; its caller role is held by a [3-of-4 Safe](https://etherscan.io/address/0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6).

## Reviewer notes

### Mechanism

The proxy runs BridgeEth. withdraw (line 182) and withdrawNativeToToken (line 236) both require _verify, which hashes the packed message, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA and compares the result with the stored admin address (lines 356-360). At the block admin() is an account with no code. updateAdminAddress (lines 262-266, onlyRole(DEFAULT_ADMIN_ROLE)) replaces it; the DEFAULT_ADMIN_ROLE holder, also owner(), is a Safe 1.3.0 with threshold 3 of 4 owners. The contract is not paused. The admin role can also move tokens and ETH out directly with withdrawERC20Token and withdrawEthFromContract, without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _verify only compares the ECDSA-recovered address with admin (lines 356-360).
- Ruled out: a fixed signer: updateAdminAddress replaces it, and the role holder is a live Safe with threshold 3.
- Ruled out: a paused or closed path: paused() is false at the block.
- Ruled out: the signed path as the only exit: the admin role has withdrawERC20Token and withdrawEthFromContract (lines 319-347).

### Questions

- Which tokens other than EKTA v2 were ever paired or deposited here, and does the bridge hold any of them? Only ETH and EKTA v2 balances were read (both zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
