---
id: loadarcadecups-d033bd0c-rotate-signer-before-migrating
format: 2
title: Arcade cup scores stop counting if a game signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: nothing breaks until a game signer moves its account to real code; the deployer can still
  wire it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  name: LoadArcadeCups
  code: verified
  code_url: https://etherscan.io/address/0xd033bd0ca003016611866509064a5bc8c8f1dae1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b41bc82aca255cb53c39c14204645110fe79c11'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Wire only a game registry whose signer keys can be replaced, and have any game signer rotate before its
  account takes real code.
evidence_level: source
checks:
- id: unwired
  call: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: wired()(bool)
  is: false
  says: the contract is not wired, so no game registry or coin slot is set
  for:
  - evidence-2
  - what
- id: no-registry
  call: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: cabinets()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the game registry address is unset
  for:
  - evidence-2
  - what
- id: no-slot
  call: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: slot()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the coin slot address is unset
  for:
  - evidence-2
  - what
- id: no-cups
  call: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: cupCount()(uint256)
  is: 0
  says: no cup has been opened on this contract
  for:
  - evidence-2
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  is: 0
  says: the address holds no ETH
  for:
  - evidence-2
  - what
- id: deployer
  call: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: deployer()(address)
  is: '0x6b41BC82acA255Cb53c39c14204645110fE79c11'
  says: the deployer recorded at construction is 0x6b41bc82aca255cb53c39c14204645110fe79c11
  for:
  - admin
- id: deployer-live
  nonce: '0x6b41bc82aca255cb53c39c14204645110fe79c11'
  is: 25
  says: the deployer key has sent 25 transactions, so it can still call wire
  for:
  - justification
  - what
- id: wire
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 54
  - 61
  has: if (msg.sender != deployer || wired) return false;
  says: only the deployer can wire the contract, and only once
  for:
  - action
  - justification
  - what
- id: signer-check
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 105
  - 116
  has: if (signer == address(0) || _recover(digest, sig) != signer) return false;
  says: a score counts only when its signature recovers to the signer the game registry reports
  for:
  - evidence-1
  - what
- id: signer-source
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 208
  - 213
  has: cabinets.staticcall(abi.encodeWithSignature("cabinetOf(uint256)", cabinet))
  says: the trusted signer is read fresh from the game registry on every submission
  for:
  - action
  - evidence-1
- id: recover
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 222
  - 229
  has: return ecrecover(
  says: the score's signature is recovered with ecrecover alone, no ERC-1271 fallback and no gas argument
  for:
  - evidence-1
  - what
- id: payout
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 118
  - 141
  has: 'amount = (snapshot[id] * (i == 0 ? 60 : (i == 1 ? 25 : 15))) / 100;'
  says: the pot pays the standing board's top three; no signature is needed
  for:
  - evidence-3
  - what
- id: sweep-ok
  source: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  file: loadgame/ArcadeCups.sol
  lines:
  - 143
  - 153
  has: if (c.host != msg.sender || c.swept || block.timestamp < uint256(c.closes) + SWEEP_AFTER) return 0;
  says: the host sweeps what is left a week after the window closes; no signature is needed
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xd033bd0ca003016611866509064a5bc8c8f1dae1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d033bd0c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: the author showed the row''s signed-shortcut claim wrong — the player never signs; submit
    verifies the game registry''s signer with plain ecrecover (PQ-17 rotate-signer-before-migrating), so the card
    is filed under that issue. Unwired and dormant at the block (no registry, no cup, no ETH) but the deployer''s
    one-time wire can still restart the path; whether the registry can replace keys is the card''s open question.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks re-run green at block 26438999 and every claim is backed: the contract is unwired (wired false, registry and slot zero, cupCount 0, 0 ETH), the deployer key is live (nonce 25) and wire is its one-time path, submit verifies the game registry's signer with plain ecrecover (no ERC-1271, no gas argument), and collect and sweep need no signature. The PQ-17 migration notice under rotate-signer-before-migrating is the right pattern: the player never signs; only a game signer moving its account to real code stops score submissions. The open question (which registry gets wired, and whether its signer keys can be replaced) correctly keeps the card a candidate."
  claims: "eb43b5961b59e865fcbb3a78389b2f41dd691ba1a29dab2de775a9f8d9caf2b8"
related: []
---

## What happens

The contract is unwired: no registry, no coin slot, no cup, no ETH. Its deployer can still wire it once; scores then count only on the game signer's key. A game signer whose account takes real code stops recovering, so its scores stop. A 7702 delegation still counts; payouts and sweeps still work.

## Evidence

- [submit](https://etherscan.io/address/0xd033bd0ca003016611866509064a5bc8c8f1dae1#code) recovers each score's signature with ecrecover and compares it with the signer the game registry reports; there is no ERC-1271 path.
- The game registry and the coin slot are unset, no cup exists and the address holds no ETH ([state](https://etherscan.io/address/0xd033bd0ca003016611866509064a5bc8c8f1dae1)).
- Paying the standing board and the host's sweep of the rest need no signature ([collect, sweep](https://etherscan.io/address/0xd033bd0ca003016611866509064a5bc8c8f1dae1#code)).

## Reviewer notes

### Mechanism

wire() (lines 54-61) is the only configuration path: the deployer sets the game registry (cabinets) and the coin slot (slot) once, and the wired flag blocks a second call. open() then needs wired and a playable cabinet; enter() takes each entrant's fee through the slot. submit() (lines 105-116) accepts an entrant's score only if _recover(digest, sig) equals the signer that _signerOf (lines 208-213) reads fresh from cabinets.cabinetOf(cabinet). The digest binds the chain id, this address, the cup, the player and the score, hashed with the personal-message prefix; _recover (lines 222-229) calls ecrecover directly, with no gas argument and no ERC-1271 fallback. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so one game signer moving its account to real code stops every score submission for that cabinet's cups: boards freeze, collect() still pays the standing board (lines 118-141) and the host sweeps what is left (lines 143-153). At the block the contract is unwired, no cup exists, it holds no ETH, and the deployer (an externally owned account with 25 transactions) can still call wire once.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: none; the only signature check is ecrecover (lines 222-229), and no isValidSignature appears in the source.
- Ruled out: The row's old root issue (a user acting by signature beside a direct call) does not fit: the player never signs; submit is the player's own call and the required signature is the game signer's (lines 105-116).
- Ruled out: The signed path is not closed for good: wire() is one-time but unspent (lines 54-61), and the deployer's transaction count is 25 at the block (check deployer-live).
- Ruled out: A fixed gas amount on the recovery: none; _recover calls ecrecover with no gas stipulation (lines 226-228).
- Ruled out: The signature is checked and used in the same call (a signed score redeemed once, like a signed order), and nothing on chain relied on it earlier, so this is not a signature re-checked after others relied on it.
- Ruled out: execute(bytes[]) delegatecalls this contract's own functions for the caller and adds no signature path (lines 158-166).
- Ruled out: Payouts do not need the signature: collect() pays the standing board and sweep() gives the host the rest (lines 118-153).

### Questions

- Which game registry the deployer will wire is unknown, so whether a game signer's key can be replaced, and by whom, cannot be shown from this contract; the action assumes the team wires a registry that can replace keys, and who would hold a game signer's key is likewise unknown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
