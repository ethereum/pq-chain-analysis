# SSV Network: a recount of the validators whose encrypted shares are public

For `ssvnetworkssvstakingupgrade-dd9bc35a-rsa-encrypted-secret`. The card's totals came from a full log scan and the beacon state; this counts them again from XATU's tables, at the card's block (26,639,553, epoch 496,250).

| What | The card | This recount |
|---|---|---|
| Validators added and not removed | 62,126 | 62,126 |
| Of these, on the beacon chain | 61,071 | 61,071 |
| Active stake | 5,171,254 ETH | 5,171,254 ETH |
| With 0x00 withdrawal credentials | 1,245 (39,840 ETH) | 1,305 (41,760 ETH), and 916 whose credentials the table lacks |

**Why the last row differs.** The card read the credentials from the beacon state at the slot itself. XATU's credentials table records changes and can lag, so validators that had just moved from 0x00 still show as 0x00 here. The card's lower number is the better one.

**How.** The last `ValidatorAdded` or `ValidatorRemoved` log of each public key, blocks 17,507,487 to 26,639,553 (`canonical_execution_logs`); its validator index (`canonical_beacon_validators_pubkeys`, epoch 498,780 and later, since an index never changes); its status and effective balance at epoch 496,250 (`canonical_beacon_validators`); its latest credentials up to that epoch (`canonical_beacon_validators_withdrawal_credentials`).
