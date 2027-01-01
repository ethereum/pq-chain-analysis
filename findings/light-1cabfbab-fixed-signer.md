---
id: light-1cabfbab-fixed-signer
format: 2
title: Light claims need one signer key set once; real code on it stops them
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  name: Light
  code: verified
  code_url: https://etherscan.io/address/0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc6b752684883d75ccd48e1f1ae9ab43e59d8dc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: cmp
  source: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  file: contracts/Light.sol
  line: 71
  has: return hash.recover(signature) == root;
  says: a signature counts only when ECDSA recovers the stored root
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  file: contracts/Light.sol
  line: 48
  has: require(isValidSignature(msgHash, _signature), "Not authorized to mint");
  says: a claim reverts unless the signature counts
  for:
  - evidence-1
  - what
- id: init
  source: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  file: contracts/Light.sol
  lines:
  - 40
  - 44
  has: require(!initialized, "only initialized once");
  says: initialize writes root once, guarded by a flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flag
  storage: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  slot: '0x5'
  is: '0x000000000000000000000001bd9a9ad5223a6bda6ba8027a7cdd305141258418'
  says: the initialized flag (low bytes above root) is 1 and root is set
  for:
  - evidence-2
  - justification
  - what
- id: root
  call: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  fn: root()(address)
  is: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  says: the stored signer key
  for:
  - what
- id: owner
  call: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  fn: owner()(address)
  is: '0xdc6b752684883d75ccd48e1f1ae9ab43e59d8dc3'
  says: the owner is a live address
  for:
  - what
- id: devmint
  source: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  file: contracts/Light.sol
  line: 78
  has: function devMint(address[] calldata _addr, uint256[] calldata amount) external onlyOwner{
  says: the owner mints without a signature
  for:
  - justification
  - what
- id: minted
  call: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  fn: minted()(uint256)
  is: '820'
  says: 820 passes are minted
  for:
  - what
- id: max
  storage: '0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000002710'
  says: the cap is 10,000
  for:
  - what
- id: "who-sends"
  source: "0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955"
  file: "contracts/Light.sol"
  line: 51
  has: "_mintTo(msg.sender);"
  says: "claimWL acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: root-code
  code: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  is: empty
  says: 'the stored signer has no code: an ECDSA key controls it'
  for:
  - what
  - justification
- id: root-nonce
  nonce: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  is: '0'
  says: 'the stored signer account has sent no transaction'
  for:
  - what
- id: owner-code
  code: '0xdc6b752684883d75ccd48e1f1ae9ab43e59d8dc3'
  is: empty
  says: 'the owner has no code'
  for:
  - what
- id: owner-nonce
  nonce: '0xdc6b752684883d75ccd48e1f1ae9ab43e59d8dc3'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1cabfbab, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Light claims need one signer key set once; real code on it stops them. Light is an ERC-1155 collection
    whose claims need a signature from one stored key. The owner set that key once; initialize cannot run again.
    If that account takes real code, claims revert; an EIP-7702 delegation keeps working. The owner can still mint
    with devMint; 820 of 10,000 are minted. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Light.sol:71 compares ECDSA recovery with root, set once by onlyOwner initialize (flag 1, slot 5); root has no code and nonce 0; owner (nonce 68) can devMint; claims send the signature; 820 of 10,000 minted"
  claims: "d22c5379aaa146872d7734e9aca646f4d40e5ab57ac722560132b3b160a0f93e"
related: []
---

## What happens

Light is an ERC-1155 collection whose claims need a signature from one stored key. The owner set that key once; initialize cannot run again. If that account takes real code, claims revert. Claimants cannot make it vouch. The owner can still mint with devMint; 820 of 10,000 are minted.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955#code) accepts a claim only when ECDSA recovers the stored root key.
- [initialize](https://etherscan.io/address/0x1cabfbab1b9fc89e7906fb58bd0cbabf4042a955#code) requires its initialized flag to be false, and the flag is 1 at the block.

## Reviewer notes

### Mechanism

claimWL and claimDC (Light.sol 46-60) hash msg.sender with a label and require isValidSignature, which is hash.recover(signature) == root (line 71). root is written only in initialize (lines 40-44), onlyOwner and guarded by the initialized flag, which is set at the block (slot 5). No other function writes root, the contract is not a proxy and has no upgrade selector. The root account is a plain account with no transactions sent. Under EIP-8151 a recovery of an account with real code returns nothing, so every claim would revert; the owner's devMint (lines 78-92) mints without a signature. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only recovers with ECDSA (line 71).
- Ruled out: a setter for root: initialize is the only write and it cannot run again (lines 40-44, slot 5).
- Ruled out: no value is held (ETH balance 0 at the block), so whose money is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: the action is filled in; who holds the key does not change it.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
