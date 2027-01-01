# 3D print price calculator

Type in the grams and print time from your slicer, and get what the print costs you and what to charge for it. You enter your own costs once, and the calculator remembers them.

![The calculator showing a cost of $5.56 and a final price of $7.00](images/calculator.png)

It works offline, and nothing you type leaves your computer.

## Get started

1. Press **Code > Download ZIP** on this page and extract the folder.
2. Double-click `calculator.html`. It opens in your browser on Windows, macOS or Linux.
3. Press **My costs**, enter your values and press **Save**.
4. Type the filament, hours and minutes of a print.

## Set your costs

![The My costs screen with example values](images/my-costs.png)

The values in the screenshots are only examples. Use your own.

| Value | What to enter |
| --- | --- |
| **Filament price** | What you pay for 1 kg, including tax and shipping. This is the only required value. |
| **Currency symbol** | Shown in front of every price: `$`, `€`, `£`, `₹` or any other, up to 4 characters. It only changes the symbol, so enter all your costs in that currency. |
| **Electricity** | Cost per hour of printing: your printer's average watts ÷ 1000 × your price per kWh. |
| **Nozzles and wear** | What you set aside per hour for nozzles, belts and other parts. |
| **Printer time** | What you charge per hour for keeping the printer busy. |
| **Failed prints** | Extra percentage that covers prints that fail. |
| **Packing** | Fixed amount added to each order. |
| **Profit** | Percentage added on top of the full cost. |
| **Round price up to** | `1` rounds up to a whole number and `0.5` to the next half. Leave it blank to round up to 0.01. |

Use a point for decimals, such as `0.5`. Anything left blank counts as zero.

Your values are saved in the browser you used. If you switch browsers, clear its site data or move the file, you may need to enter them again.

## The formula

```
hourly rate = electricity + nozzles and wear + printer time
cost        = (grams × filament price ÷ 1000 + hours × hourly rate) × (1 + failed prints %) + packing
final price = cost × (1 + profit %), rounded up
```

With the example values, a 100 g print that takes 4 hours works out like this:

```
hourly rate = 0.05 + 0.10 + 0.50 = 0.65
cost        = (100 × 20 ÷ 1000 + 4 × 0.65) × 1.10 + 0.50 = 5.56
final price = 5.56 × 1.20 = 6.67, rounded up to 7.00
```

## See where the money goes

Press **Detailed Breakdown** under the final price to see what you spend on each part of a print and what you earn from it. Costs you left blank are not listed.

![The breakdown of a $7.00 print: $5.56 of costs, line by line, and $1.44 earned](images/breakdown.png)

## Tips

- **Enter** moves to the next box. In its own window, **Esc** closes the calculator.
- For multicolour prints, use the slicer's total grams, including purge waste.
- If you type something that isn't a number, the box turns red.

![The filament box turns red when it contains 12a](images/invalid-number.png)

## Optional: open it with Win+R on Windows

This opens the calculator in its own small window when you type `price`. It needs [Python](https://www.python.org/downloads/) and uses Microsoft Edge or Google Chrome.

1. Put the folder somewhere you will keep it.
2. Double-click `setup.cmd` once. It creates a shortcut called `price` in `%LOCALAPPDATA%\Microsoft\WindowsApps`.
3. Press **Win+R**, type `price` and press **Enter**.

If you move the folder, run `setup.cmd` again. To undo it, delete `price.lnk` from that folder.

## Files

| File | What it does |
| --- | --- |
| `calculator.html` | The whole calculator |
| `price.pyw` | Opens the calculator in its own window (optional) |
| `setup.cmd` | Makes the Win+R shortcut on Windows (optional) |
| `THIRD-PARTY-NOTICES.md` | Licences of the projects used here |

## Credits

Built with [Claude Code](https://claude.com/claude-code). The pixel bot typing in the corner is a small tribute to its mascot. This project is not affiliated with Anthropic.

The design uses styling from [shadcn/ui](https://ui.shadcn.com), effects from [Magic UI](https://magicui.design) and the [Geist](https://github.com/vercel/geist-font) font. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
