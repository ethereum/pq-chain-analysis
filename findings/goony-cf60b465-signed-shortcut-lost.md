---
id: goony-cf60b465-signed-shortcut-lost
format: 2
title: Goony's signed presale mints stop for buyers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer moves its account to real code; the public sale, open now, needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  name: Goony
  code: verified
  code_url: https://etherscan.io/address/0xcf60b4657d1537066c90035cf138c75c578f7313#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb07fbfc54222c8d8613106f7f7db133d70d6ae35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Keep the public sale, which needs no signature, open to buyers whose accounts have real code when reopening
  the presale.
evidence_level: source
checks:
- id: rec-presale
  source: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  file: GOONY.sol
  line: 74
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: mintPresale requires the recovered signer to be the caller
  for:
  - evidence-1
  - justification
  - what
- id: rec-express
  source: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  file: GOONY.sol
  line: 89
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: mintExpress requires the recovered signer to be the caller
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  file: GOONY.sol
  line: 143
  has: return ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: public-nosig
  source: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  file: GOONY.sol
  lines:
  - 102
  - 112
  has: function mintPublic(uint256 _tokenAmount) public payable {
  says: mintPublic mints to the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setters
  source: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  file: GOONY.sol
  lines:
  - 159
  - 167
  has: function setPresale(bool _status) public onlyOwner {
  says: the owner turns the presale, express and public sales on and off
  for:
  - action
  - what
- id: presale-off
  call: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  fn: presaleStatus()(bool)
  is: false
  says: the presale is off
  for:
  - evidence-2
  - what
- id: express-off
  call: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  fn: expressStatus()(bool)
  is: false
  says: the express sale is off
  for:
  - evidence-2
  - what
- id: public-on
  call: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  fn: publicStatus()(bool)
  is: true
  says: the public sale is on
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  fn: owner()(address)
  is: '0xb07fbfc54222c8d8613106f7f7db133d70d6ae35'
  says: the owner is this account
  for:
  - action
  - what
- id: owner-live
  nonce: '0xb07fbfc54222c8d8613106f7f7db133d70d6ae35'
  min: 1
  says: the owner has sent transactions; it is a live key
  for:
  - action
  - what
- id: supply
  call: '0xcf60b4657d1537066c90035cf138c75c578f7313'
  fn: totalSupply()(uint256)
  is: 1428
  says: 1,428 tokens are minted, below both signed sales' caps
  for:
  - notes
- id: owner-eoa
  code: '0xb07fbfc54222c8d8613106f7f7db133d70d6ae35'
  is: empty
  says: the owner is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf60b465, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-20 to PQ-19 INFORMATIONAL: Goony presale/express mints check the buyer''s own signature against
    msg.sender; public mint at the same price needs none; dormant, live owner can reopen; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Goony's signed presale mints stop for buyers whose accounts take real code: all 12 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cov"
  claims: "c1221215299d0d1e1047474f753803041efd755c285d5ec306ca61161056eb37"
related: []
---

## What happens

Goony's presale and express mints require a message signed by the buyer's own ECDSA key. Both are off, and the owner can reopen them; the open public sale needs no signature. Buyers whose accounts take real code lose the signed sales; an EIP-7702 delegation still works.

## Evidence

- [mintPresale and mintExpress](https://etherscan.io/address/0xcf60b4657d1537066c90035cf138c75c578f7313#code) require the signer recovered with ECDSA to be the caller.
- [mintPublic](https://etherscan.io/address/0xcf60b4657d1537066c90035cf138c75c578f7313#code) takes no signature; the public sale is on, the presale and express sales are off.

## Reviewer notes

### Mechanism

mintPresale (lines 72-85) and mintExpress (lines 87-100) call check(name, signature), which hashes the buyer's chosen name as EIP-712 Web3Struct and recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 169); the result must equal msg.sender. Then the sale flag, supply caps, price and per-wallet count are checked and tokens are minted to the caller. mintPublic (lines 102-112) mints at the same price with no signature while publicStatus is on. The owner, an EOA with 508 transactions, toggles all three sales with setPresale, setExpress and setPublic (lines 159-167). totalSupply is 1,428, below the presale cap (3,245) and the express cap (4,895), so the signed paths are dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ECDSA.recover only calls ecrecover and the code has no isValidSignature (ECDSA.sol line 169).
- Ruled out: path closed for good: presaleStatus and expressStatus are false, but the owner is a live EOA (nonce 508) and setPresale/setExpress can turn them on; totalSupply 1,428 leaves room under both supply caps.
- Ruled out: a break with nobody migrating: ecrecover is reached through Solidity's builtin, which forwards all gas, and the dossier lists no replays.
- Ruled out: the tx.origin == msg.sender gate in all three mints: under EIP-8141 a migrated account sending its own frame transaction is tx.origin, so mintPublic stays open to it.
- Ruled out: account logic (the old root issue): the recovered address is compared with the caller, not with the address the code runs at; this is an NFT sale, not account code.
- Ruled out: money at stake: the contract holds 0 ETH and buyers pay the same price either way, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
