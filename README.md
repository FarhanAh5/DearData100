# Dear Data 100 - Eating In vs Eating Out

My Dear Data 100 project for IN1007 Creative Coding.

I recorded everything I ate and drank for 3 weeks (19 Oct to 8 Nov), 172 things in
total, to see how much of it I make myself, how much I buy, and what it costs me.

## The sketch

Every circle is one thing I ate or drank.

- green = I cooked it
- red = I bought it
- blue = family made it
- bigger circle = cost more

The circles are sorted into boxes:

- each week has a row for weekdays and a row for the weekend
- each row is split into morning (before 12), afternoon (12 to 5) and evening (after 5)

At the bottom of each box is how many things I had a day on average, and how much
I spent a day.

## How to run it

Open `DearData100.pde` in Processing and press run. There's nothing to click or press,
it's just a picture of my data.

## Creativity (SCAMPER)

- **Eliminate** - my first version had a row for every single day with the date on it.
  I got rid of the day rows so you can see the pattern instead of 21 separate days.
- **Combine** - each box combines three things: which week, weekday or weekend, and
  time of day.
- **Modify** - I changed the layout from one long list into boxes, and added the
  average a day to each box so they're easy to compare.

## What it shows

- I hardly ever buy breakfast, mornings are nearly all home or family food.
- Most of my spending is in the afternoons and evenings.
- I spent more each week, and week 3 weekday evenings cost the most.
- Week 1 looks emptier because I only started counting drinks from 22 Oct (see `CODES.md`).

## Files

- `DearData100.pde` - reads the data, sorts each thing into its box and draws everything
- `Meal.pde` - the Meal class, one object per thing I ate or drank
- `data/meals.csv` - the data
- `CODES.md` - what the letters in the data mean
