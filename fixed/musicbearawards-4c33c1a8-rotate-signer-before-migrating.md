---
id: musicbearawards-4c33c1a8-rotate-signer-before-migrating
format: 2
title: Presale mints stop if the whitelist key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist key moves to real code; the presale is closed and the owner can set
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  name: MusicBearAwards
  code: verified
  code_url: https://etherscan.io/address/0x4c33c1a8486d80c1aed2c074454681956ebb2195#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f0cf9e0551cfbc7de678777b47f8d25f40a0d6d'
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a whitelist key without real code with setWhitelistAddress before reopening the presale.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  line: 134
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the reference address
  for:
  - evidence-1
  - justification
  - what
- id: signer-used
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  lines:
  - 156
  - 162
  has: whitelistAddress,
  says: presaleMint requires a signature of the stored whitelistAddress
  for:
  - evidence-1
  - what
- id: ozver
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.5.0)
  says: the recovery is OpenZeppelin ECDSA 4.5.0, which has no ERC-1271 path
  for:
  - evidence-1
  - what
- id: slot
  storage: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  slot: '0x13'
  is: '0x0000000000000000000000002b7ba9aac5b0b7706a7888343fe119509e2939de'
  says: the stored whitelist key is 0x2b7b...39de
  for:
  - what
- id: signer-code
  code: '0x2b7ba9aac5b0b7706a7888343fe119509e2939de'
  is: empty
  says: the whitelist key's account has no code
  for:
  - justification
- id: rotate
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  lines:
  - 90
  - 93
  has: function setWhitelistAddress(address _newAddress) public onlyOwner {
  says: the owner can replace the whitelist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  fn: owner()(address)
  is: '0x3f0cf9e0551cfbc7de678777b47f8d25f40a0d6d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x3f0cf9e0551cfbc7de678777b47f8d25f40a0d6d'
  is: 35
  says: the owner is an account that has sent 35 transactions
  for:
  - justification
  - what
- id: window
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  line: 169
  has: presaleEnd > 0 && block.timestamp < presaleEnd
  says: presale mints need the time before presaleEnd
  for:
  - what
- id: end
  call: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  fn: presaleEnd()(uint256)
  is: '1652547540'
  says: the presale ended at 1652547540, 2022-05-14
  for:
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  lines:
  - 103
  - 105
  has: function setPresaleEnd( uint256 _newEnd) public onlyOwner {
  says: the owner can move the presale end
  for:
  - action
  - evidence-2
  - what
- id: split
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: MBA.sol
  line: 41
  has: PaymentSplitter(team_, teamShares_)
  says: the ETH the contract receives is split among the team payees
  for:
  - whose
- id: release
  source: '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  line: 127
  has: function release(address payable account) public virtual {
  says: payees withdraw their share with release
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c33c1a8486d80c1aed2c074454681956ebb2195'
  is: '12768000000000000'
  says: the contract holds 0.012768 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c33c1a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MusicBearAwards: presaleMint needs an OpenZeppelin ECDSA 4.5.0 signature from the stored whitelist
    key, no ERC-1271; the owner, a live plain account, can replace it with setWhitelistAddress and reopen the presale.
    LOW to INFORMATIONAL migration notice (PQ-17); dormant (ended 2022-05-14). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs OZ 4.5.0 ECDSA recovery to the slot-19 key (ecdsa, ozver, slot); the owner can rotate it and move the presale end (rotate, reopen)"
  claims: "ad5be0e8824f5c79262b7f993652724089263875350e57837d5ee6e8493b8b60"
related: []
---

## What happens

This NFT collection mints presale tokens only with an ECDSA signature from a whitelist key stored in the contract. The presale ended in May 2022; its owner can reopen it. If the key's account has real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x4c33c1a8486d80c1aed2c074454681956ebb2195#code) needs a signature that recovers, with ECDSA only, to the stored whitelist key.
- The [owner](https://etherscan.io/address/0x3f0cf9e0551cfbc7de678777b47f8d25f40a0d6d) can replace the key with setWhitelistAddress and move the presale end, which passed on 2022-05-14.

## Reviewer notes

### Mechanism

presaleMint (MBA.sol lines 149-188) calls verifyAddressSigner(whitelistAddress, keccak256(abi.encode(max, msg.sender)), signature), which compares whitelistAddress with toEthSignedMessageHash().recover(signature) from OpenZeppelin ECDSA 4.5.0 (line 134); there is no ERC-1271 or code-size branch. It then requires presaleStart <= now < presaleEnd, the per-buyer max, maxSupply and presalePrice. At block 26,438,999: whitelistAddress (slot 19) is 0x2b7b...39de, an account with no code and nonce 0; presaleEnd is 1652547540 (2022-05-14), so the signed path is dormant; paused is false; totalSupply 387 of maxSupply 750. The owner 0x3f0c...0d6d, an account with no code and nonce 35, can call setWhitelistAddress (lines 90-93), setPresaleStart and setPresaleEnd (lines 95-105) to reopen the presale with any key. The 0.012768 ETH held goes to the five team payees through PaymentSplitter release.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a whitelist key with code: verifyAddressSigner calls ECDSA.recover (OpenZeppelin 4.5.0) only, lines 127-135.
- Ruled out: a direct path for the key holder (PQ-19, step 3): the whitelist key only signs for buyers; minting without it is the owner's airdrop/forceMint or the public sale, which is closed (publicStart is 0, line 195).
- Ruled out: a gas amount fixed in the code or a rechecked signature: the recovery goes through the Solidity ecrecover with all gas, and each signature is used in the same call that mints.
- Ruled out: the path closed for good: the owner is an account with no code that has sent 35 transactions and can move the presale window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
