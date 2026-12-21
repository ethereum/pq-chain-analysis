---
id: coolapesnft-3ccad627-rotate-signer-before-migrating
format: 2
title: Cool Apes mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if a signer account moves to real code; the owner can replace either signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  name: CoolApesNFT
  code: verified
  code_url: https://etherscan.io/address/0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d25c29a84dff118c81323c7c5313bb02a867512'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the sale proceeds, then replace a sale signer with setSignerAddress or setPrivateSignerAddress
  before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  file: contracts/CANFT.sol
  line: 51
  has: 'return (isPrivate ? _privateSignerAddress : _signerAddress) == hash.recover(signature);'
  says: the ECDSA-recovered address is compared with the stored public or private signer
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  file: contracts/CANFT.sol
  lines:
  - 54
  - 56
  has: require(matchAddresSigner(hash, signature, false), "DIRECT_MINT_DISALLOWED");
  says: buy requires the public signer's signature
  for:
  - evidence-1
  - what
- id: privatebuy
  source: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  file: contracts/CANFT.sol
  lines:
  - 72
  - 74
  has: require(matchAddresSigner(hash, signature, true), "DIRECT_MINT_DISALLOWED");
  says: privateBuy requires the private signer's signature
  for:
  - evidence-1
  - what
- id: setters
  source: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  file: contracts/CANFT.sol
  lines:
  - 112
  - 123
  has: function setPrivateSignerAddress(address addr) external onlyOwner {
  says: onlyOwner setters replace the public and private signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  fn: owner()(address)
  is: '0x1d25c29a84dff118c81323c7c5313bb02a867512'
  says: the owner is a live EOA that can call the setters
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x1d25c29a84dff118c81323c7c5313bb02a867512'
  is: 7
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
- id: salelive
  call: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  fn: saleLive()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: signer-pub
  storage: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  slot: 14
  is: '0x0000000000000000000000001d25c29a84dff118c81323c7c5313bb02a867512'
  says: the public signer is the owner's address
  for:
  - what
- id: signer-priv
  storage: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  slot: 15
  is: '0x0000000000000000000000004049196e94748fcf0ff4f9e6b52b5fd804d4c018'
  says: the private signer is set
  for:
  - what
- id: pub-code
  code: '0x1d25c29a84dff118c81323c7c5313bb02a867512'
  is: empty
  says: the public signer has no code today
  for:
  - what
- id: priv-code
  code: '0x4049196e94748fcf0ff4f9e6b52b5fd804d4c018'
  is: empty
  says: the private signer has no code today
  for:
  - what
- id: withdraw
  source: '0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46'
  file: contracts/CANFT.sol
  lines:
  - 100
  - 102
  has: payable(msg.sender).transfer(address(this).balance);
  says: the only ETH exit pays the owner with a 2,300-gas transfer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3ccad627, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the public signer is the owner, whose only ETH exit is withdraw''s 2,300-gas transfer;
    impact should be funds-locked, not liveness (severity stays INFORMATIONAL, balance 0); action: should also tell
    the owner to withdraw first, or to check its new code accepts a 2,300-gas transfer, before moving its account
    to code (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoolApesNFT, used alone: buy and privateBuy accept only an ECDSA signature from the stored public
    or private signer; the live owner can replace either (onlyOwner setters). Both sales live (saleLive, 276 of
    5,000 minted). Re-rated LOW to INFORMATIONAL (migration notice). Refuter objected on impact and action: the
    public signer is the owner, whose only ETH exit is withdraw''s 2,300-gas transfer, so impact is funds-locked
    and the action tells the owner to withdraw first; both corrected, resubmitted and accepted.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA vs stored signers, live sale, owner setters, owner is public signer paid by 2,300-gas withdraw. PQ-17 INFORMATIONAL funds-locked fits."
  claims: "84d12d7a708485272bd517f8416b43796b84a7359e988d82f4c116fc2891f6aa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: both sale signers are storage values the owner replaces by a direct onlyOwner call that recovers no key (CANFT.sol 112-123; check setters), and the owner is a live account (owner, owner-eoa), so rotating the key is the fix; withdraw pays the owner on its own call (line 101), which under the owner's #3455 ruling runs the owner's code first and is not a lock. Read by #3445."
related: []
---

## What happens

Cool Apes sells NFTs only to buyers who bring an ECDSA signature from one stored signer per sale, and its sale is open. If a signer's account moves to real code, that sale refuses every buyer; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46#code) compares the ECDSA-recovered address with the stored signer; buy and privateBuy require it.
- The [owner](https://etherscan.io/address/0x3ccad627e9bac83d649eb3bb9a8502ac7b79dd46#readContract) can replace either signer with setSignerAddress, setPrivateSignerAddress or setBothSignerAddresses.

## Reviewer notes

### Mechanism

buy (line 56) and privateBuy (line 74) require matchAddresSigner (lines 50-52), which compares hash.recover(signature) (OpenZeppelin ECDSA) with _signerAddress or _privateSignerAddress. There is no ERC-1271 path and no code-size branch. At block 26,438,999 saleLive is true, 226 public and 50 private tokens are minted (caps 3,200 and 1,500), so both signed paths are live. _signerAddress (slot 14) is 0x1d25c29a…, the same EOA as owner() (slot 10, nonce 7); _privateSignerAddress (slot 15) is 0x4049196e…, an EOA with no code and nonce 0, presumed live. setSignerAddress, setPrivateSignerAddress and setBothSignerAddresses (lines 112-123) are onlyOwner and replace either key; the owner is a live EOA. Under EIP-8151, once a signer's account has real code, recover gets no address and the sale reverts for every buyer until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: matchAddresSigner has none (lines 50-52), so the 65-byte ERC-1271 rule does not apply.
- Ruled out: a proxy or clone: the tool read no proxy slots and no DELEGATECALL; the dossier lists no copies and no proxies pointing here.
- Ruled out: a direct path for buyers: none; gift (lines 90-98) mints without a signature but only for the owner.
- Ruled out: fixed-signer: the signers are storage values with onlyOwner setters (lines 112-123), and the owner is a live EOA.
- Ruled out: a rated issue: no fixed gas amount in the recovery and no signature checked later on chain; the contract holds 0 ETH at the block.
- Ruled out: withdraw (line 101) pays the owner with a 2,300-gas transfer; the contract holds no ETH, so nothing is locked today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
