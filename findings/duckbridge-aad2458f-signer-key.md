---
id: duckbridge-aad2458f-signer-key
format: 2
title: DuckBridge pays token claims on its verify key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging the verify key drains deposits; the owner can hand the key to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaad2458f2a279accd9f6d11fb991369f83a47b07"
  name: "DuckBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaad2458f2a279accd9f6d11fb991369f83a47b07#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xd408edf30ddeddea353accb987198129e95b9207"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: recover
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 1026
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: verify recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 873
  has: function updateVerifyAddress
  says: updateVerifyAddress changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  fn: verifyAddress()(address)
  is: '0x29c3321ccf4450c6409f46d3858905b00813d3eb'
  says: The signer it keeps in storage is 0x29c3321ccf4450c6409f46d3858905b00813d3eb at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x29c3321ccf4450c6409f46d3858905b00813d3eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: tokens-source
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  lines:
  - 786
  - 809
  has: tokenList[1] = TokenData(
  says: the constructor registers two tokens, the _duckAddress at index 1 and the _ddimAddress at index 2
  for:
  - what
- id: duck
  call: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  fn: tokenList(uint256)(address,bool,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0xc0ba369c8db6eb3924965e5c4fd0b4c1b91e305f'
  - true
  - false
  - 0
  - 0
  - 0
  - 0
  - 0
  - 1675330115
  says: the token at index 1 is 0xc0ba369c, registered, live and with no daily cap at the block
  for:
  - what
- id: ddim
  call: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  fn: tokenList(uint256)(address,bool,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '0xfbeea1c75e4c4465cb2fccc9c6d6afe984558e20'
  - true
  - false
  - 0
  - 0
  - 0
  - 0
  - 327701540570444700494220
  - 1675531679
  says: the token at index 2 is 0xfbeea1c7, registered, live, with a daily cap of about 327,701 at the block
  for:
  - what
- id: dep
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 834
  has: token.safeTransferFrom(msg.sender, address(this), _amount);
  says: deposit pulls the user's own tokens into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 866
  has: IERC20(tokenData.tokenAddress).safeTransfer(_to, _amount);
  says: a signed claim pays the named recipient from the pool
  for:
  - what
  - evidence-2
- id: duck-empty
  call: '0xc0ba369c8db6eb3924965e5c4fd0b4c1b91e305f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: The bridge holds none of the token at index 1 at the block
  for:
  - what
  - notes
- id: ddim-empty
  call: '0xfbeea1c75e4c4465cb2fccc9c6d6afe984558e20'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: The bridge holds none of the token at index 2 at the block
  for:
  - what
  - notes
- id: no-proxy
  storage: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the bridge is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
- id: add-token
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  lines: [919, 933]
  has: 'tokenAdded[_tokenAddress] = true;'
  says: 'addToken lets the owner register more tokens'
  for:
  - what
  - notes
- id: totm
  call: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  fn: tokenList(uint256)(address,bool,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 4
  is:
  - '0x6ff1bfa14a57594a5874b37ff6ac5efbd9f9599a'
  - true
  - false
  - 2025402492914547054304
  - 0
  - 0
  - 0
  - 400000000000000000000000
  - 1675246799
  says: 'The token at index 4 is 0x6ff1bfa1, registered and live, with 2,025.4 in recorded fees, at the block'
  for:
  - what
  - notes
- id: totm-held
  call: '0x6ff1bfa14a57594a5874b37ff6ac5efbd9f9599a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 165524502658898785588
  says: 'The bridge holds 165.52 of the token at index 4 at the block'
  for:
  - what
  - notes
- id: fees
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  lines: [906, 914]
  has: 'IERC20(tokenData.tokenAddress).safeTransfer(msg.sender, toTransfer);'
  says: 'withdrawFees pays the whole recorded fee of a token to the owner'
  for:
  - notes
- id: emergency
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 951
  has: 'require(!tokenAdded[_tokenAddress], "cannot withdraw from existing token");'
  says: 'emergencyWithdraw refuses registered tokens'
  for:
  - notes
- id: idx9-empty
  call: '0x5f0366c9962193fa774cdce9602195593b49f23c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: 'The bridge holds none of the token at index 9'
  for:
  - notes
- id: idx6-empty
  call: '0x33840024177a7daca3468912363bed8b425015c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: 'The bridge holds none of the token at index 6'
  for:
  - notes
- id: idx7-empty
  call: '0x26ff6d16549a00ba8b36ce3159b5277e6e798d18'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: 'The bridge holds none of the token at index 7'
  for:
  - notes
- id: idx3-empty
  call: '0x4ee438be38f8682abb089f2bfea48851c5e71eaf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: 'The bridge holds none of the token at index 3'
  for:
  - notes
- id: idx5-empty
  call: '0x957891c11616d3e0b0a76a76fb42724c382e0ef3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  is: 0
  says: 'The bridge holds none of the token at index 5'
  for:
  - notes
- id: fees-revert
  call: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  data: '0x5e318e070000000000000000000000000000000000000000000000000000000000000004'
  from: '0xd408edf30ddeddea353accb987198129e95b9207'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: 'withdrawFees(4) from the owner reverts at the block'
  for:
  - notes
- id: fee-capped
  source: '0xaad2458f2a279accd9f6d11fb991369f83a47b07'
  file: DuckBridge.sol
  line: 837
  has: '_amount.sub(_fee)'
  says: 'a deposit reverts when its fee is above its amount, so recorded fees never exceed what was paid in'
  for: [notes]
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_duckbridge_aad2458f passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "f7633e0aeb936abb4fb8446d9328991e14dea592388565dc5fd15d790688aca0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One ECDSA verify key signs every claim (line 1026) and the owner sets it (873); my own fork run also paid out all 165.52 of token 4 by the one-time-signer route, so MEDIUM holds."
  claims: "da5ecd33af01636bc1b535d2c33269bf70c67e5fcccc6964333c5668f289b098"
related: []
---

## What happens

The bridge holds deposits of the tokens its owner registers and pays cross-chain claims on its verify key's ECDSA signature, within a daily per-token cap when one is set. It holds 165.5 of one now, which has no on-chain price. Forging the verify key drains whatever is deposited.

## Evidence

- [transferReceipt](https://etherscan.io/address/0xaad2458f2a279accd9f6d11fb991369f83a47b07#code) recovers the signature with ECDSA and requires the stored verify key.
- A signed claim then [transfers](https://etherscan.io/address/0xaad2458f2a279accd9f6d11fb991369f83a47b07#code) the pool's tokens to the named recipient.
- [transferRequest](https://etherscan.io/address/0xaad2458f2a279accd9f6d11fb991369f83a47b07#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

transferRequest (DuckBridge.sol 821-838) pulls a registered token from the user (834): the constructor registers two (786-809) and addToken (919-933) lets the owner add more; at block 26,600,000 indices 1 to 9 hold eight distinct tokens. transferReceipt (841-871) is external with no modifier: it refuses a replayed claim, requires the token live (857), recovers the signature over (tokenIndex, from, to, amount, chainId, index, this) with ecrecover (1036) and requires the stored verifyAddress (0x29c3321c, a plain account), then pays the named recipient from the pool (866) within the daily per-token cap when one is set (861-864). updateVerifyAddress (873-876) is onlyOwner and installs another ECDSA key. At block 26,600,000 the bridge holds no ETH and 165.52 of the token at index 4, 0x6ff1bfa1 (live, unpriced, so value.usd stays 0), and none of the other registered tokens. It is not a proxy, and it has no upgrade selector. The pool's only exit is verify-signed claims (withdrawFees, 906-914, reverts for index 4, whose recorded fee exceeds what it holds; emergencyWithdraw, 951, refuses registered tokens). Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the owner can hand updateVerifyAddress to a contract with a post-quantum check that sets a one-time made-up signer for each payout; the fork run pays out all 165.52 and refuses every other signature.

### Checks

- eth_getCode at block 26,600,000: 9,252 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0xd408edf30ddeddea353accb987198129e95b9207
- Sourcify/Blockscout for 0xaad2458f2a279accd9f6d11fb991369f83a47b07: verified, name DuckBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- balanceOf(bridge) at block 26,600,000 for each of the eight tokens XATU transfer logs show it received, all registered: 165.52 of 0x6ff1bfa1 (index 4), 0 of the seven others.
- updateVerifyAddress installs only ECDSA keys, but run from a contract with a post-quantum check it sets a one-time signer for each payout (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the tokens (the owner registers more than two, eight now) and the holdings (165.5 of one, not empty).
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
