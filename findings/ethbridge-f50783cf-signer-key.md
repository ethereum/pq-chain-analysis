---
id: ethbridge-f50783cf-signer-key
format: 2
title: ETHBridge pays any token out on its signer key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging the signer key drains the deposits; the owner can hand it to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf50783cff2b7e880ce58588c849ea06b7a1e478b"
  name: "ETHBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf50783cff2b7e880ce58588c849ea06b7a1e478b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4a6262296754d9b7bee1596c1ab578d67decb782"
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
  source: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  file: browser/ETHBridge.sol
  line: 810
  has: require(ECDSA.recover(signature, _signature) == signer, "invalid signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  file: browser/ETHBridge.sol
  line: 817
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  fn: signer()(address)
  is: '0x4a6262296754d9b7bee1596c1ab578d67decb782'
  says: The signer it keeps in storage is 0x4a6262296754d9b7bee1596c1ab578d67decb782 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x4a6262296754d9b7bee1596c1ab578d67decb782'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: dep
  source: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  file: browser/ETHBridge.sol
  line: 795
  has: TransferHelper.safeTransferFrom(_ercToken, msg.sender, address(this), _amount);
  says: deposit pulls the user's own tokens, of any kind, into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  file: browser/ETHBridge.sol
  line: 812
  has: TransferHelper.safeTransfer(_ercToken, msg.sender, _amount);
  says: a signed withdrawal pays the caller the token the request names
  for:
  - what
  - evidence-2
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  is: 0
  says: The bridge holds 0 ETH at the block
  for:
  - notes
- id: holding
  call: '0x3b4f7cb9e60362a49dd04eb0091a374d340e3efd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  is: 501429792816013548899415455
  says: 'The bridge holds about 501,429,793 of the token 0x3b4f7cb9 at the block'
  for:
  - what
  - notes
- id: no-proxy
  storage: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0xf50783cff2b7e880ce58588c849ea06b7a1e478b'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_ethbridge_f50783cf passes; the post-quantum batch pays the pool out and the other signatures are refused'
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
  claims: "1174d4fc00bd21be462e7655400472b342382cba78c6570ccd0db821c2d6d681"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs one ECDSA signature (line 810) and changeSigner is the owner's (817); my own fork run also paid out all 501,429,793 tokens by the one-time-signer route, so MEDIUM holds."
  claims: "871e9f01020d4893e20034c19e1961c713448c92064c7a5142661cff3fd7ba3e"
related: []
---

## What happens

The bridge pays any token out to a caller on its signer key's ECDSA signature; deposits pull any token in. It holds about 501 million of one token now, which has no on-chain price. Forging the signer key drains whatever is deposited.

## Evidence

- [withdraw](https://etherscan.io/address/0xf50783cff2b7e880ce58588c849ea06b7a1e478b#code) recovers the signature with ECDSA and requires the stored signer.
- A signed withdrawal then [transfers](https://etherscan.io/address/0xf50783cff2b7e880ce58588c849ea06b7a1e478b#code) the named token to the caller.
- [transit](https://etherscan.io/address/0xf50783cff2b7e880ce58588c849ea06b7a1e478b#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

transit (browser/ETHBridge.sol 793-797) pulls any token the depositor names (795). withdraw (799-815) is external with no modifier: it refuses a reused withdraw id (800), recovers the signature over (chainId, this, token, amount, sender, withdrawId) with ECDSA (810) and requires the stored signer (0x4a626229, a plain account — the same account as owner()), then pays the caller (812). changeSigner (817-819) is onlyOwner and installs another ECDSA key. The signer can move any deposited token out by signing a withdrawal naming a recipient it chooses — the way to fund a new deployment. At block 26,600,000 the bridge holds no ETH and about 501,429,793 of the token 0x3b4f7cb9 (unpriced, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the owner can hand its ownership, and with it changeSigner, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: all of the about 501,429,793 held tokens are paid out, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused.

### Checks

- eth_getCode at block 26,600,000: 5,604 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x4a6262296754d9b7bee1596c1ab578d67decb782
- Sourcify/Blockscout for 0xf50783cff2b7e880ce58588c849ea06b7a1e478b: verified, name ETHBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Holds no ETH and no priced token at block 26,600,000; balanceOf gives about 501,429,793 of 0x3b4f7cb9, the only token XATU transfer logs show sent to it. The contract has no owner withdrawal; the signer's own signed withdrawals are the exit.
- changeSigner installs only ECDSA keys, but run from a contract with a post-quantum check it sets a one-time signer for each payout (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the holdings (about 501 million of an unpriced token, not about $0).
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
