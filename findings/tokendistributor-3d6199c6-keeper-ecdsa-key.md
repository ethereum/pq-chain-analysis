---
id: tokendistributor-3d6199c6-keeper-ecdsa-key
format: 2
title: A forged keeper key can pay out any token this distributor holds
status: confirmed
severity: LOW
justification: A keeper's ECDSA key releases any token held; the owner can replace keepers, one known operator.
category: quantum-exposure
pattern: PQ-4
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x1548c73d55e3d3000b5351852790b05fc67d2b28'
value:
  usd: 1039
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move keeper authority to post-quantum keys; the owner replaces keepers with setAuthorizedKeeper.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: claim
  source: "0x865e1268f8a5fe2021216ddbe2becabd5aba7595"
  file: src/token-distributor/TokenDistributor.sol
  line: 60
  has: external onlyKeeper {
  says: claimERC20 is open to keepers only
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: "0x865e1268f8a5fe2021216ddbe2becabd5aba7595"
  file: src/token-distributor/TokenDistributor.sol
  line: 67
  has: IERC20(_tokenAddress).safeTransfer(_account, _amount);
  says: a claim sends any token to the account named
  for:
  - what
  - evidence-1
  - justification
- id: keeper-gate
  source: "0x865e1268f8a5fe2021216ddbe2becabd5aba7595"
  file: src/access/KeeperManager.sol
  line: 46
  has: if (!authorizedKeepers[_ERC2771MsgSender()]) {
  says: a keeper is the sender, direct or relayed
  for:
  - what
  - notes
- id: setter
  source: "0x865e1268f8a5fe2021216ddbe2becabd5aba7595"
  file: src/access/KeeperManager.sol
  line: 61
  has: function setAuthorizedKeeper(address _keeper, bool _authorized) external onlyOwner {
  says: the owner adds and removes keepers
  for:
  - what
  - evidence-2
  - justification
  - action
- id: trusts
  call: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x884dbad85355edd71fac528fe613eb4cd1b4e3a9'
  is: true
  says: the Infinex forwarder is trusted at the block, a second route for a forged keeper
  for:
  - notes
- id: fwd-recover
  source: '0x884dbad85355edd71fac528fe613eb4cd1b4e3a9'
  file: src/forwarder/InfinexERC2771Forwarder.sol
  line: 219
  has: isValid && recovered ==
  says: the forwarder relays a request only on its ECDSA signature
  for:
  - notes
- id: keeper
  call: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  fn: authorizedKeepers(address)(bool)
  args:
  - '0xfb563bc096b4c747071ee6c46f101ad876471034'
  is: true
  says: one keeper is authorized at the block
  for:
  - what
- id: keeper-claim
  tx: '0x8eccfb85f11103042c9296efdd2279f00e6aabe203e8b0f88befe50570070354'
  to: '0xcea8aaa918bc6c19e5b77841ebd77ff3188385af'
  ok: true
  says: a claim the keeper signed and a relayer submitted went through
  for:
  - what
  - notes
- id: snx-held
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  is: 6779202891261499836864
  says: the distributor holds SNX at the block
  for:
  - whose
- id: owner-withdraw
  source: "0x865e1268f8a5fe2021216ddbe2becabd5aba7595"
  file: src/token-distributor/TokenDistributor.sol
  line: 113
  has: function withdrawERC20(address _recipient, uint256 _amount, address _tokenAddress) external onlyOwner {
  says: the owner can take the tokens out at any time
  for:
  - whose
  - justification
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000003d6199c6f6091fb215c1a1c906b08a4bfcc3ac86"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xa1496b3a395deb02baf3d2d2a5dc1fe65f5511895058c8ab503fffdbc4fc46df"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000865e1268f8a5fe2021216ddbe2becabd5aba7595"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xa1496b3a395deb02baf3d2d2a5dc1fe65f5511895058c8ab503fffdbc4fc46df"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, notes, what, whose]
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A keeper is authorized at the block and a claim it signed is on chain; the owner can replace keepers, one known operator."
  claims: "5b34d4e919a740fe677c01a95f66c2543216f35bc9715f686fbc9941456df592"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A keeper is authorized at the block and a claim it signed is on chain; the owner can replace keepers, one known operator."
  claims: "0f1ce161be43e6d8bf3d8ac475e2dd8250901526a7d7805c182e83ce8ccbe309"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "a6ecc1a2ba523d753e584424e0029d559be51698e2c81f0572dc7b144979fa9d"
related:
- infinexerc2771forwarder-884dbad8-forwarder-ecdsa-only
---

## What happens

This distributor pays out any token it holds to any account when an authorized keeper calls claimERC20. One keeper is authorized at the block and a claim it signed has gone through, so its key is on chain. The owner can replace keepers or withdraw the tokens.

## Evidence

- [claimERC20](https://etherscan.io/address/0x865e1268f8a5fe2021216ddbe2becabd5aba7595#code) sends any amount of any token to the account named, and only checks that the caller is a keeper.
- [setAuthorizedKeeper](https://etherscan.io/address/0x865e1268f8a5fe2021216ddbe2becabd5aba7595#code) lets the owner add or remove keepers.

## Reviewer notes

### Mechanism

claimERC20 (TokenDistributor.sol lines 60-68) checks onlyKeeper, an idempotency key and a non-zero amount, then sends _amount of _tokenAddress to _account. onlyKeeper reads authorizedKeepers[_ERC2771MsgSender()] (KeeperManager.sol line 46), so a keeper acts either directly or through a trusted forwarder. A forged keeper key pays out by a direct call; the Infinex forwarder, which checks only ECDSA, is a second route. The owner sets keepers (line 61), adds and removes trusted forwarders (lines 77 and 88), and can withdraw the tokens itself (TokenDistributor.sol line 113).

State at the block: one keeper, 0xfb563bc096b4c747071ee6c46f101ad876471034, is authorized. It is an account with no code that has sent no transaction of its own, and a claim it signed was relayed: transaction 0x8eccfb85 calls 0xcea8aaa9 with the Infinex forwarder, a request whose from is that keeper and whose call is claimERC20 on this distributor, and a 65-byte signature over it, so the keeper's public key is on chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 5,963 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x1548c73d55e3d3000b5351852790b05fc67d2b28
- Etherscan shows source for 0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86 only as a Similar Match of 0x865e1268f8a5fe2021216ddbe2becabd5aba7595 (TokenDistributor), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,438,999: 0.00 ETH + 1 priced token = $1,039; the SNX is the operator's to distribute, since the owner can withdraw it and no user has a claim on it, so `whose` is operator
- Read: isTrustedForwarder(Infinex forwarder) true at the block, the owner (scaffold), authorizedKeepers for the keeper read from its authorization log, the claim transaction's calldata. Keepers are a mapping, so the read is for the one keeper the deployment's log names.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; the keeper read at the block and its signed claim found, `whose` set to operator, the keeper question settled.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
