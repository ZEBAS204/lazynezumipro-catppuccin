<# :
@echo off
set "SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -STA -Command "iex ((Get-Content -LiteralPath $env:SELF) -join [Environment]::NewLine)"
if errorlevel 1 pause
exit /b
#>
# Accent picker for the unofficial Catppuccin themes for Lazy Nezumi Pro.
# It only edits folders named Catppuccin* inside the Lazy Nezumi Pro themes folder.
$ErrorActionPreference = 'Stop'

$Accents = @('rosewater','flamingo','pink','mauve','red','maroon','peach','yellow','green','teal','sky','sapphire','blue','lavender')
$Palette = @{
    latte = @{ rosewater = '#dc8a78'; flamingo = '#dd7878'; pink = '#ea76cb'; mauve = '#8839ef'; red = '#d20f39'; maroon = '#e64553'; peach = '#fe640b'; yellow = '#df8e1d'; green = '#40a02b'; teal = '#179299'; sky = '#04a5e5'; sapphire = '#209fb5'; blue = '#1e66f5'; lavender = '#7287fd'; base = '#eff1f5'; crust = '#dce0e8' }
    frappe = @{ rosewater = '#f2d5cf'; flamingo = '#eebebe'; pink = '#f4b8e4'; mauve = '#ca9ee6'; red = '#e78284'; maroon = '#ea999c'; peach = '#ef9f76'; yellow = '#e5c890'; green = '#a6d189'; teal = '#81c8be'; sky = '#99d1db'; sapphire = '#85c1dc'; blue = '#8caaee'; lavender = '#babbf1'; base = '#303446'; crust = '#232634' }
    macchiato = @{ rosewater = '#f4dbd6'; flamingo = '#f0c6c6'; pink = '#f5bde6'; mauve = '#c6a0f6'; red = '#ed8796'; maroon = '#ee99a0'; peach = '#f5a97f'; yellow = '#eed49f'; green = '#a6da95'; teal = '#8bd5ca'; sky = '#91d7e3'; sapphire = '#7dc4e4'; blue = '#8aadf4'; lavender = '#b7bdf8'; base = '#24273a'; crust = '#181926' }
    mocha = @{ rosewater = '#f5e0dc'; flamingo = '#f2cdcd'; pink = '#f5c2e7'; mauve = '#cba6f7'; red = '#f38ba8'; maroon = '#eba0ac'; peach = '#fab387'; yellow = '#f9e2af'; green = '#a6e3a1'; teal = '#94e2d5'; sky = '#89dceb'; sapphire = '#74c7ec'; blue = '#89b4fa'; lavender = '#b4befe'; base = '#1e1e2e'; crust = '#11111b' }
}
# How strongly each icon pixel is tinted by the accent (gzip + base64)
$Masks = @{
    arrow_up_hover = 'H4sIAAAAAAAC/93Ruw3AIBAEUaq8AgivM2iCphyQrU+2EL9b5NiTvnBC+GnAybgCXIFV8bl6VWpFRQuxrALR7Foyg2mi5mszT7vtOtqqs8262qi7dfWsqW+vMntUI/0QD2Z6/HsDpN5iDUkDAAA='
    arrow_down_hover = 'H4sIAAAAAAAC/93RuRHAMAhEUaqkAIV0JjWhphwoW9uj0Q2MY/+Qly2AU/BMgmNR2DCWCEtfg6HVdG2m6bBTZ9t1tVV3m/W0oZo11Q1Ij7IkY80sLNn8Q7kKPke98zLnWVUiW+mv3Q9nqnRJAwAA'
    section_checked = 'H4sIAAAAAAAC/+2YT0hUURTGH4FgC6OEBEGIMCEGl0YQQS5q4SJyq5sWElELKcKChDIIZswSiSkaxxYiSTkgFS1imqBtkasWKoLIkCmGhuHdJ++e0fHee+47977XyvNtnHfuOd/veP+892aCgMVisVgsFovFYrFYLNa+kRDhn/Z8C1wmq9C0frSzmrWXLzMWxNcD/6EBySiJ5ZYqmK76xe3c+brEG5DuM9ufVk5Y1uDwUpg9W5NwA9L9W/h5tRnF1y1A/lxtog1I9+9wtdyE4JuWdirmjybYQGhVO7NzvdpqxB8pV9UsH0usgdDo0EJV5PdxE35xT9XPhoQaCG1q5vfEVg1LUFTqyo1BEh2EHgfnlOgPnZ9VK8stCTQQOjTMquGCYQFeqUkbbbEbCOubf6nhD8YN+EZN2zwZswH536+o4U/IAZxWE9dScRqQtY1lNV5Cb0AFNXX9tH8DsrLZAR8Ek2ry1gXfBmRd2zpt7dFNKM75NSCrUptkPFS8VQv+nvFpAPBravxzgD1/KzXaHtjqcG9AVpzaUOPFAH//QBsQl1wbkPntf5CtJxA+RCc0vy63BmT2eYGsvUD5EJ7SKi+6NCBzz25ha2/ho0vQQ29AZnZq8Y86R+fDwLhW3U1tQOZ1aPH3BoyBL5CnoeilNSCzurT4hIli4sPQc83hKqUBbPJfGyFGPoyNaR590Q3IjCsCed4LEh8G8+5LgE3+NIJA+GgDd+0NyNFrWnwKI2B8GB7RnAZsDcix3qitR+GjM5DBG5AjfYTJJ/AhYZTeAIYvWOwtfPQUPLCl39TS39nSbXx0D7zA5zOtJY9bza18yMlp8Ry2nTPEySfyIWlYi+fNd5NBLXEswjqCD1lPtHjWdDO/R558Mh/SHtmPNPbAyEUaR/Ihb8C2sNhJzUb7RvMhcQhvADunowRbAh89WZPVxc+cJt+Jj94Hqr5Dv3TZeq58dHt/qZRq31nECM2TxkeXoIi9reaJlkQ+ensrtaZSqYLr2rvz0T1g1ATZkMyH/IcUfJbuR+dDQX80/rGDnQMfKm5HpaVd3Fz4UHLHnjTkZObER58FLuc+Dh+KruMJ9x2tHPlRSzDo6uTKh7JbsfG+fPRZsK2n7j7ufPQ9G3svT5qP3QcyPi4+fPMXnbSXiRffdCse9vPw4+vHMONp4cmH6u7K5Q1fB18+lPeQf5dJmg/1l33xsfm7z4L+GOUx+JXfCXNxqlksFovFYrFYLBaLxWLtC/0DnOTPngBAAAA='
    section_checked_hover = 'H4sIAAAAAAAC/+2YTUhUURTHJ3KRBC0jlPYtpMUsZiGh0qaIKIgiiMJdYK3SaFEQ2iYQioikEInKICukZPwCAxcFQ1G56GP6FILQGkiILEKCK75zhpl555737rnvtfL8F+o795z/78y75304mYxKpVKpVCqVSqVSqVSqVSNjgl+5sTY8TFeB6bp8J8Is/OBn3YL5tek/NACMp8ZsjzwJdT9XkhtSbwDcZ1f+bI3Ar1mE9MaUGwD3j3DQwvN/lAsaMml2UIM3JsfQNyxWSppSbACsPlcCu634tX+qi5pTawCMFqpDLezoVbQ1pQbAplQbtGzBs3BhNpUGwOR7KLpE+TdJaWsKDQQO9aVw+I1lA4ZJ8f7EDQT1G5fC4S/WARwl5TsSNgA33X/h8DxzAU4Qg52JGghq1/92xdsa2JuggaCy8a87PpN5QEw6vBsI6rYYt73nh7Dds4GgarM7Hq/USVJx2KsBBv+Nf/4b7io4Jm8AKppIfK6WVcs33BB2SRuA/JxhRs8wfIzeI3XdsgYgexuJz4ZJYT57BjolDUBulj/5PB/jY6S2170ByNxF4l8ph/LZLehxbQDy2kj8kwVj4eNKP6nvc2sAsg6S+IyNYuPj0oDfFkDOHhJ/bYVY+bg2SDyuxzcAGe0k/s7OsPNx8RZxuRrXAKzvI/H3DILhsw0MRjcAq0cN87ZjnPm4fIU4DUU1AGvH40bPhc/OQJ5vAFZOkvgH3p/nY8IN9wYg3kXibyPsI/iYcZf4DUeln3AYPUc+pvSR+GP+fPaS5JeR5pF8dguecONM8cVo72g+Jl0m8YL9bnIxPlHGx6xLJD5lu5n3kLTncc5xfPaDvaDP0gGXfZLy2Y9WDL/K0H8fp+N94/mYeIF/onB3qoKDrQOfHe1X1cX9opMv4rP3gWKl9o5k9KR8zO0m8VK5dCruAknGZ2dgjntbLThaOvLZGZhvzmazk9K9l/PZGbBqxtnQmY/5513w0+5+7nwsOBuPnxDYCfjs6437C1IyPpacik4aF5mJ+OyzQHLdJ+FjUQefMCS0EvLjtmBU6iTlsy+5gUbERmI+1p2zLT2S+8j57Hu2ue9h48Hn7gN5Hxcfvn0GRrxMvPhYe8bruk+Dj8WnK4GHnhaefKw+UD685uvgy8fyI87fy6TNx/pDvvjE/Mqz4HaC8gT88ndE4/UJqlUqlUqlUqlUKpVKpVKtCi0DSSHSZABAAAA='
    section_hover = 'H4sIAAAAAAAC/+2bPWgUQRTHp7AwWAQFJdoIB4JKEAxoG7FRJI02NqJ1TCcBQUSIksIjQYVIAmJIFL85FZPcCRolKFzED7TxjGIdsLNJgqJr2HkX7vbt7M7MvvdisVMk3Lvl//uzsztf751Sectb3vL2f7YgCP8Vfs7WP7u1zPzw7/ZlpY9eBkhuwt5Q6ouPAQp8AbTmPAwQ4HesiHkYyI7f2aD2ydlAZvyuJjlnA1nxJyJ6Xx0NZOVPRgVrbgay8tvmoopuD2H25+9HVNJpICJ4/+ajmt8cDFCMP+gOfLY3oFgMfLA2QMJv+R2VfWFrgGb+W78Y1X1laYBo/l+LDFiuB7LztcS6hajyGysDBHytsQVJv7YxQMEPItNwvU1bGCDhm+6ARRfQ8LXMVqReTTVAxDd1wfs0A1R8LdSJ9J+nGCDja6UO1y6g45sMVBINEPK11j6EeJZkgJyvuhBjIsEAJR/EDiNIyWyAlA9qBxFl0miAlh/EL8oTuoCYD3pHrR9Caj4InkTxe0l+CfnGLigndBglHyRP2z0DDHzQ7A5sFqUcfBA9azMOsPBBtQ/Fb8VPGuR8kB1A8dHYWZOeD7pFFL8Zt2xg4INwP4rfjVk3cfBBeRTFr+KFIwsfpMdQfBytnHn4oD2eaICTD+JDKP4gsnfi4oP6IxQfad48svEDwyFZMNa0e+bjg34Fxa83Hh8w8gHwEMXvUOUf7Aw8NXUBOx8MvEPxC0J8MFBF8aIQHwzMchhwOGXFW8PgshA/MPDra8JV45cE7/8eHD8n+fyhTEFwSvL9q6F4r+T48x3FeyTHX/zyD8qMv/qyGYZX32H+NY69MusPM15k/TWN4v0y6y99SQnFh2TWn/qKMopflFl/6wsmTC+ezP7riWnMl9l/jqD4sMz+07T5G5TZf5vwRZnzB/3dMIpfkTl/0V9dQvFrMudP+pvzVkegbOePA+Y9p8T565n0oy/O8+e+pDGf//y9x/b4myf/0Gt585nyL8dSTx1Z80/daWM+b/7tOGLckMm/mVI/t2Xyj/rzAdNBj0j+Wx1ySn5S5//VEaR/Xyj/Hn7Y75j8Jq6/6HDIuzLUn+y2TPkx1d90Wo/5LPVH7Uh6Sqj+SMXX3pSF6q9UfO1RRaj+LPy7Dek+Fqq/C9tml4oLen7LomvVESkf1x5WJetPWxe8Cv+o+GuWvGtPKfjt856Fn0T8qQx9T8Hv+tWs91a4/l61/WmUeyn9+4NlAw1qM/K/v1Bqw5Lfo0c2/rU6VRwzjP8Fnyefcv7b+Nfj0aOc/zfVSqvz+7O85S1veeNq/wCwZYxzAEAAAA=='
    checkbox = 'H4sIAAAAAAAC/93UvQqAIBRAYd//NQKHHBzcfYQgiEJyaZBbBEGLQ2Q/FFIIcZuiOvM3H0LeF8zXeZPeMNLiRoBDDdc9aphqJ9QUjfunqZ80I2ry75n4loEBN8aiJqs6O4x7bmtaC0xZGah9zV7bu5OhSZL7Cp9SGuxhIhqvsSDOhUzhheshC+iKACgQBQAA'
    checkmark = 'H4sIAAAAAAAC/+3QMQqDQBAF0H9dG2ErjxBECGide6QRgiDYpEkZsPEkk0Gzzro6s2nS+cvhMft3gL/n9gPJ2hSpHdDb5JqDyEaVY2KjJp+JhSpPGD2ULm4lhEGv68lb5u09rruQUUgvt2jCLVNI1h+UBvm2u5iEZ08U7ph0couXQvgJmSsEfALaJSLgIyQJeJIkMTokW6SQEKlEkEE8MsmCYkJ7lNgyowlntvkAXmv2YhAFAAA='
    link_checked = 'H4sIAAAAAAAC//v/nzLwA8769+8/dcAXKhjxFFPsN9yhbz8SNgEA0t36JRgBAAA='
    power = 'H4sIAAAAAAAC/+3BMQEAAADCoPVPbQwfoAAAAAAAAAAAAAAAAAAAAAAAeBg2QTg6AEYAAA=='
    power_hover = 'H4sIAAAAAAAC/+1ZLYgqXRg2DJww4cAJJwxMGDAYhC8YLmwwCBsEg0HYYBA23LCwYcKFDRsWDILBIBgMCwaDYBAMBsEwQZhgGDAYBiZMEAzCBMPAhPnOnOPedVz33pUzrt8H50l7Z++e5/153vc9P6mUgICAgICAgMAlEYoQCAgICAj87wEK5Wq1nAfX4i+2JtPppF24Er38MLZddzX6KV2FXkJ10/N9b/6MrmKApLQtPwx9q4mvoQAJ7PkXTeUq/FhtL/0gCKym8j0JQCie/t/8apwfoguUegqXnh4zh18UrbVk+VdjAsg+PhWjP0g01yn1YWhMdHzEH4Zh5P+hANTHybxflVNASpIePkxWrj2qHPKnT/LfjWx3NbwHyRkgAUjoHW/nLTvpd36cbi8Dyq+hd/5MZ+n5nj2syTCpFAAEKkPHI1SrYSXOT/1vH/JXh6sgDDx7UJYQSIr+dmAT+nBjdeP+r8jHcNk65E93rQ356K16BSmRspQgzLUtL4q0PcqmPvAHcf7UjxEJQOhvrYaWSF8ECOnGhiwZOuatdPid8AeUP32YaunWdKLPm8m9nIABEpTLY2cXRd+swTh/h8W/HeeHtXmUgZ0zLED+GgBIa1gR/XbRwOAU/+rIf4Dr1jaSwOIFc0uQZL82iVYLVn0tpqd3/wm/FGvMWp8mZj0ucwcAQI1WOYl+SQFxmnTHZv6rcX6oFM0oA75VVyAvP6pQ9/3lUZf/nJ9Uhtq0IpvXw4IMeIfsSzTkw42RV2Qpnpm3/He0OL8kK3mDStDUMV8PAOjHwKFFfuw+YXnjbx/N3ygALaoAu5fl68IAVo1I/N6sqBxLCWj7+LeP9z9ka1Q0ooa5HZf5WgBQXmgm7UH6w0JA+YyfBCAziH4XLHQufgllei6dMU8flQyUbpSa0P7IT0rgmdnd1iBX9ecnVEhG6SO/hLvUf7uLpY/8ZSOS7XqQ4xEgQFW2zOTmRCdDjN/pyif+8GZKx+C0yLMZBFhfUIpB5oSO4R/4YaZPEzev8bRggOoWS7F2Yhnw6jB+cGpqMHFaTzwCBLhJS9yqqyfCKL3am91uY3dO7dVVZrn1zMWvsC2OpWun0ticmATj+il+7XlJi5PrcERKPMpiuHhUP5ER+GR1pD5bjJ/P/+6a+a+eWcZQfdorh4+/4zAVKefyk8bJhiPm6b+4xbYY9fP9b7DmXOfpfynYWL3V35ln1TSL3PIXH/8jjeK6n8XyWVczODNc0wF0xzf/ymZI22j+PAFAJT+J5nZgFPj4c7NomXBePZe/xgyfpPk2YMp4uxfgOX2ctN86FY7b40o/caRFZbQZ/YPPWAnif4YbKv9fnAcAUKICDOcV5YwKQPvw+2aB9wCSnnp0yLXSX1cAxJm2y8KGU7znryZNgD8tffkwBRAuz3zaN3TuAyjImwEbJNpXAwDVdIs2v2Ce5T9/w96arVWDypd6kKzAGrPZbSZwAQDy9PwXrns/0FcMkBV006fiD8xcEvcvkG7BSQ9oaOjvwxRgrDXo1iO0G3IS/KncYsfceUT4b2NAxhjpcxqw3UxN6P5Lp2oiC97LCP1RhJD8/qfBzLXvkrqAgwOaz3A7JQYo8qchkGUFgHuDduzQ7cippJCesTW3sweYUj4LAUQquX3d/9fNFKeSu4At2DtmgFHPkV3ZKQsgIjvdXN1k9J6RTfJOXrqzfaYBu19BUY2hwzTIRBeEHd319nbuFvlknwTAvcNWDjazenQNiBQoIwgIIJJhNJzAbWNG7wmJ91Yp6ScRUFnQQURGgTNtVGhpyRAqCqGPflYrjdnexNCLXVQmlYKSyaqArO8ar3ox+1sEMFt8ejXcvX3krujmEu8xUma8D290vWub486Lfk+gNzpj09n6+18F64FymecgCb5Ybz4SE7yNa1O4G8///Xlr6eBir1EgN3LfqSJnCQ7/vXP6mYu+hYHKbL0LTyPYuePbiz8FgtLI3QYn2LerfkH6jodAkNanDsn5uxGBt16Nf6rg+95e1dLL0LRtx3VdxzYGz7cYfPMjtESexdRMJqNhcsl+nRd4AQEBAQEBAQEBAQEBAQEBAQEBAQGB/y7+BfjbT/QARgAA'
    power_pressed = 'H4sIAAAAAAAC/+2aL4jj3hbHKwoRFYWKiEJEISIiEFERiIi4EBGIiAhERAQiKgojRgyMWFEYMVBRMTBixULFioERAyNGFEZUDFRUFEZUFCoqChUDFSMKFfl9z0na/b3lvd399c/Me48efr/d2d7O/Zxz7jnnnnuTQuEkJznJSU6S/iwfPO1R6P9g4mPh/3Tmo+H/cOqj0f9w8mPi/2T2o+L/YPrj4n8//5HxvwUcG/87wtHxv0EcH/9rxgfgfwn5CPyvKB+C/wXms/n/TIqSVGaRpOLH9ypFwCu5QIWP1kAqVSpyraZCajW5UilJH0kvlYmuajqLppIG5dKH2b6h1w2jjv+NjQbSR/idl71aU3XDLFeqkIpsGrpaq3IgHHUdJEnimMvops0f4Q/b3GoAJ0jHCniKuYoMOOh107Id2WlcXDRs2bEtsw4NoAKWAbF4+HSQON2qCkW8rtVhvHBd9+ap339sO64rbLNe13TKBqXKCSkdOODLFTYcUgfdEo7nu2cPk/ls/JC4rucI04QKNI6ErFIkHDbfEPA6uZ3pNuGDoPWyWK0Wz5dB4EMBLAKN6rwQ8iHzEeuuqGS4pllgCwGP+0EYtgfLNF0OroIw8F3XwYBtWUhLuEFVEAeHw9dUQzetWqHgkHge8FEcb/hxHEEBz+PBQkG1TFqFQykgAa/BsbZSkAqaS+L5URQn4L9n/CSOIt/jIa1QLKgcjbUDFaRypaYj3YQie01P8YIAng+COPk7P4mzTwNfcZuOrAkkpA4FDoNXCa+qZ92nb6ERMieOk0aD+e/Dq0YjiWPWC8PfHrtNxSAF1OoBFJCQdwbwdfXy8XUyvLEDwgeEb7aH7+l6ObxqbhXwxLfBeHTfrFlQwKhV918B9r4lRO3scfK2nD1f1InE5jdvhhR/W34cx8Zlf75cjB+aihDWIVZAAl43hVuLHybLdTp/uRExC/hnnZx/xnwS8XUwT9dv47tY8WxTxwrs6YCyDO/brh7cjYFfzXrNMIop+Il/M6L4G7bBb1AKxFF41put8Nnrd99waQX2dIBUriHvHdu8Hb2t03TxeumDH+O/JGlm/PdRu9lMMvuj0L98XaTpejHsmMKxdH3PCChXwbc9/aK/AH45ufbDEBTokDSbzZtX8Neja/xI5sMBYei3J1iU1bx3rmMFKAT3N98K7qfw6mr6nfDIMuafNW5GK7a/cUZ8/hgKfKfvvk/unf0dUKrUDMv26teDNxg6ew5zPP4C/2zDP9vws+HnOXz1NmjV2QF77ENSuarqliPCxxnN+Hq+xYdRZv96a3+UD+ALF6+0AtMH33EoBcr7ud92zPaIJ/wObBh6nhf6rMAP/zPe5yH6yh2tAByAlTP12u4LQMlvCc9n85ejJMNj98n5t2R/OurkfN/LFWhQXqwmd45nW8Ye/Nz9F7TNrud3NLWXbX+kAMV/SvHfaTYzvItRD18K7igClv0mLcDuGYDl1+rgfx1jttXonPBodFw0AFAgaiQ3r2vmJ42I8A6G8AV87fyV0mXURgbUNWVXB2D5NdQ+7xEVJV30Kbp8l3sMl/hJcrvhw/3UAJECrk/R2adfmd1jAUxt5wWQZPCF2+hjNdNpF/N6xOD+C5QkviX/Y/3jBJplA1ABIRB2Z6xy5Arw5d352Hq8FkXZ+rWF1CLzhW3brECU8187VHfdfIBG4rBFnlkNLtAW68qufN57hPt1ktJcTWS2x3jLth2HQvB2smY+BZ/j8AAUgP1xc7CikRvYr+9sf0nWDMtx7qeZLyOEH3XZENtGA+oHrBkoPv7h2tkIOvMQG0EfBTOdfEMXYGhyaR++9zjHVG89Tr6Mb8IBlIRfx1R/iI8R2zYzPqVg8Ez82Z3j7M9/oqnmj8znDt/kQ4Dre+2X8Ww27rc8GrC2A5SBTzP+Jf8A/N6STHmMmM+HHLLTwflPwPE4+tBP7JfsaAR+HD6Q0xa9A/D9XmZ/EG/4BjvaZpNZBAUluh3jB/9xxovmHoD//Hc+9dXEMVmBjdislkGncl7/OOCgWTx5+8RfWVYNS7g9Ln9PAWo84g9eZpDJdud4i1aFPraIT/tEHjQu+Oru9Yf5T2TK8pk2P9+htp4l0wAlhxOC6RCyn/amKFs09ED1/fh14Xyfcf3BHhMEZL+xETqKm3zs335E+YdjSHQ2oMo06+zHr1R18K+5yoy+5FXW+kH7Wep1K6/MrRH9zhj1t67vfAbg/VeIBlf5yTefF8CxMl/rmvYDrGl6tiYol+R+vzvlziASoq7t3IFKpapqCOGxL5HLqACBJ7K7JuJrm/tH+snI7qSEB+9HAS//so98NdTqzndyJQSAKcQDJcB6eJZFoEOH+0wBNZccjysC9B8wPzjnxmzRFbT9y6Xd+z8FDYh9SQGIBsCFA1DpyQH/osAWbzE/iry7KS9Zk9yv7H4EpP7bgEt5M31/SagEkAI2YpCuujb206UYch+7YmZ+44V+YdUXmfv3OH/IqoYq8/WNHfBNRNznkQIcglvJUs/mxjSKBEdfOm+T+Xu4n/gKOlDhj2m+9cuFSHIFrKwMGhs4b0kZPjEvOGDXQ8Qqol/e5wBaog7cFl3aAtPFg+fmjTZXvR/5x4Uwb8vdgOM1XdwgVbS93E8HQFXDXWtA7Rzqya3lJKiCvu9mW55F5S/bDKknRuVLfOuWvbUaUKJo6p6XcOXMAdds0mp4pftJRArQVii4+Nu8EZLxQRAlrn41XPHqX2Tml/e9e1S1Ogg96sGRA5e6Q2WINeCOm5vunB4lltEa8Dff7oGn5Nv3DhIOQA2wfK4o6dvLF8OIkkyD7MDnefQTbTpJpBmtl2XufQu1Z2/zKQWq6EIs0eQiBAU6TtXBVhTRLZzvZ2zYjk1HVJ3OgPHrSYyNmq6f9n8QQDWACnuLQwAXG3eJogi664lYB/I73QmJqpLcT9n56ax5IO/Tcw8KQbrxv2bTcLf03A4qlXoQR3znQ9decahXqkHnecGLlM4vYT3Ml8uHeA5SrFAOwAVX+fTLaa8T6EVJNpDzqAW6LBWNuPM8yRWcXWT4Q3g/DwFWQJxPMwVwEdbvXsaOVpWKRamqOfFl92Wa0dP1ONngD/cAgBRApgeDXIH0fTEZ9rq3163W9W23N5ws3vOB1TMVx4PicwW4ub9dbDRYr5aL+Ww6nc0Xy9X2w1mbm+HD4rcK4KlX8LRcp/9B1m/3PloOlN3aYfGZAlqdN5qo9+81WC/uQyrIaEwOjicFlJqWdf3C745/VgGPATq+yE4CqqJUSkd45q2QBgadcoUddp4my9VqDVmt3sYPV75NdEs3tJpypGfhZbggW4Ts7OVE51++fDlvhrQJERzP/jQyvlwoHOuxP2lAj+J4288PgFZ29Gf60YzPazE0UOgBsM6HcDNH41Co4/EvPfstl4/6KkaRfEBO0OEGPeu+8LdGT30Veuh69BdBiiV2gsIvf9DRh18BUQj+AfStCuWyrGxElunfpY98B6aY6ZBLqVT8hFeASAuSwklOcpLCf8uLgf+z7z9++vunn/7+7ae/f/zp719/+vvnn/j+/UlOcpKTnOQkJznJSU5ykpP8P8tfYsw+NwBGAAA='
}

Add-Type -TypeDefinition @'
public static class AccentTint {
    // pixels: BGRA bytes. weights: one byte per pixel. d*: new accent minus mauve.
    public static void Apply(byte[] pixels, byte[] weights, int dr, int dg, int db) {
        for (int i = 0; i < weights.Length; i++) {
            double k = weights[i] / 255.0;
            pixels[i*4]   = Clamp(pixels[i*4]   + k * db);
            pixels[i*4+1] = Clamp(pixels[i*4+1] + k * dg);
            pixels[i*4+2] = Clamp(pixels[i*4+2] + k * dr);
        }
    }
    static byte Clamp(double v) { return (byte)System.Math.Max(0, System.Math.Min(255, System.Math.Round(v))); }
}
'@

function ConvertFrom-Hex([string]$h) {
    $h = $h.TrimStart('#')
    return @([Convert]::ToInt32($h.Substring(0,2),16), [Convert]::ToInt32($h.Substring(2,2),16), [Convert]::ToInt32($h.Substring(4,2),16))
}

function Expand-Mask([string]$b64) {
    $in = New-Object IO.MemoryStream(,[Convert]::FromBase64String($b64))
    $gz = New-Object IO.Compression.GZipStream($in, [IO.Compression.CompressionMode]::Decompress)
    $out = New-Object IO.MemoryStream
    $gz.CopyTo($out); $gz.Dispose()
    return ,$out.ToArray()
}

function Get-Flavor([string]$folder) {
    if ($folder -match '^Catppuccin(Mocha|Macchiato|Frappe|Latte)') { return $Matches[1].ToLower() }
    return $null
}

# Recolors one stylesheet. Shades of mauve keep the same strength in the new accent.
function Convert-Qss([string]$text, [string]$flavor, [string]$accent) {
    $pal = $Palette[$flavor]
    $from = ConvertFrom-Hex $pal['mauve']
    $to = ConvertFrom-Hex $pal[$accent]
    $anchorName = 'crust'; if ($flavor -eq 'latte') { $anchorName = 'base' }
    $anchor = ConvertFrom-Hex $pal[$anchorName]
    $lines = $text -split "`n"
    for ($i = 0; $i -lt $lines.Length; $i++) {
        $line = $lines[$i]
        if ($line -match ('^@(' + ($Accents -join '|') + ')@\s*=')) { continue }   # keep the palette itself
        if ($line -match '^@accent@\s*=') { $lines[$i] = $line -replace '@mauve@', "@$accent@"; continue }
        $lines[$i] = [regex]::Replace($line, '#[0-9a-fA-F]{6}\b', {
            param($m)
            $c = ConvertFrom-Hex $m.Value
            $num = 0.0; $den = 0.0
            for ($j = 0; $j -lt 3; $j++) { $num += ($c[$j]-$anchor[$j]) * ($from[$j]-$anchor[$j]); $den += [math]::Pow($from[$j]-$anchor[$j], 2) }
            $t = $num / $den
            if ($t -lt 0.05 -or $t -gt 1.02) { return $m.Value }
            for ($j = 0; $j -lt 3; $j++) { if ([math]::Abs($anchor[$j] + $t*($from[$j]-$anchor[$j]) - $c[$j]) -gt 1.5) { return $m.Value } }
            $r = for ($j = 0; $j -lt 3; $j++) { [int][math]::Max(0, [math]::Min(255, [math]::Round($anchor[$j] + $t*($to[$j]-$anchor[$j])))) }
            return ('#{0:x2}{1:x2}{2:x2}' -f $r[0], $r[1], $r[2])
        })
    }
    $text = $lines -join "`n"
    if ($accent -ne 'mauve') {
        # New file names, so Lazy Nezumi Pro does not show cached icons
        foreach ($name in $Masks.Keys) { $text = $text.Replace("/$name.png)", "/${name}__$accent.png)") }
    }
    return $text
}

function New-TintedIcon([string]$source, [string]$target, [byte[]]$weights, [int[]]$delta) {
    $loaded = New-Object Drawing.Bitmap($source)
    $rect = New-Object Drawing.Rectangle(0, 0, $loaded.Width, $loaded.Height)
    $bmp = $loaded.Clone($rect, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $loaded.Dispose()
    if ($bmp.Width * $bmp.Height -ne $weights.Length) { $bmp.Dispose(); throw "Unexpected image size: $source" }
    $data = $bmp.LockBits($rect, [Drawing.Imaging.ImageLockMode]::ReadWrite, $bmp.PixelFormat)
    $bytes = New-Object byte[] ($weights.Length * 4)
    [Runtime.InteropServices.Marshal]::Copy($data.Scan0, $bytes, 0, $bytes.Length)
    [AccentTint]::Apply($bytes, $weights, $delta[0], $delta[1], $delta[2])
    [Runtime.InteropServices.Marshal]::Copy($bytes, 0, $data.Scan0, $bytes.Length)
    $bmp.UnlockBits($data)
    $bmp.Save($target, [Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
}

function Set-ThemeAccent([string]$dir, [string]$accent) {
    $flavor = Get-Flavor (Split-Path $dir -Leaf)
    if (-not $flavor) { return }
    $from = ConvertFrom-Hex $Palette[$flavor]['mauve']
    $to = ConvertFrom-Hex $Palette[$flavor][$accent]
    if ($accent -ne 'mauve') {
        foreach ($name in $Masks.Keys) {
            $src = Join-Path $dir "$name.png"
            $dst = Join-Path $dir "${name}__$accent.png"
            if ((Test-Path -LiteralPath $src) -and -not (Test-Path -LiteralPath $dst)) {
                New-TintedIcon $src $dst (Expand-Mask $Masks[$name]) @(($to[0]-$from[0]), ($to[1]-$from[1]), ($to[2]-$from[2]))
            }
        }
    }
    $marker = '/* accent-picker */'
    foreach ($file in 'mainStyle.qss','toolbarStyle.qss') {
        $path = Join-Path $dir $file
        if (-not (Test-Path -LiteralPath $path)) { continue }
        $orig = "$path.orig"
        $current = [IO.File]::ReadAllText($path)
        # A file without the marker is a fresh install: take it as the new original
        if (-not $current.Contains($marker) -or -not (Test-Path -LiteralPath $orig)) { [IO.File]::WriteAllText($orig, $current) }
        $text = [IO.File]::ReadAllText($orig)
        if ($accent -ne 'mauve') { $text = (Convert-Qss $text $flavor $accent) + "`r`n$marker`r`n" }
        [IO.File]::WriteAllText($path, $text)   # LNP reloads the active theme on save
    }
}

# ---------------------------------------------------------------- window
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$title = 'Catppuccin accent picker (unofficial)'

function Show-Message([string]$msg, [string]$buttons = 'OK') { return [Windows.Forms.MessageBox]::Show($msg, $title, $buttons) }

try {
    $themes = Join-Path $env:LOCALAPPDATA 'Lazy Nezumi Pro\themes'
    function Get-Installed { @(Get-ChildItem -LiteralPath $themes -Directory -ErrorAction SilentlyContinue | Where-Object { Get-Flavor $_.Name }) }
    $installed = Get-Installed
    $bundled = Join-Path (Split-Path $env:SELF -Parent) 'themes'
    if ($installed.Count -eq 0 -and (Test-Path -LiteralPath $bundled)) {
        if ((Show-Message "The Catppuccin themes are not installed yet. Install them now?" 'YesNo') -eq 'Yes') {
            New-Item -ItemType Directory -Force -Path $themes | Out-Null
            Get-ChildItem -LiteralPath $bundled -Directory | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $themes -Recurse -Force }
            $installed = Get-Installed
            Show-Message "Installed. Restart Lazy Nezumi Pro and pick a theme in Settings > Theme." | Out-Null
        }
    }
    if ($installed.Count -eq 0) {
        Show-Message "No Catppuccin themes found in:`n$themes`n`nCopy the theme folders there first (see the README)." | Out-Null
        return
    }

    $form = New-Object Windows.Forms.Form
    $form.Text = $title
    $form.ClientSize = New-Object Drawing.Size(400, 350)
    $form.FormBorderStyle = 'FixedDialog'; $form.MaximizeBox = $false; $form.StartPosition = 'CenterScreen'; $form.TopMost = $true
    $form.AutoScaleDimensions = New-Object Drawing.SizeF(96, 96); $form.AutoScaleMode = 'Dpi'

    function Add-Control($type, $x, $y, $w, $h, $text) {
        $c = New-Object "Windows.Forms.$type"
        $c.SetBounds($x, $y, $w, $h); $c.Text = $text
        $form.Controls.Add($c); return $c
    }

    Add-Control Label 12 10 376 36 "1. In Lazy Nezumi Pro, select a Catppuccin theme.`n2. Click a color to try it." | Out-Null
    $script:index = [array]::IndexOf($Accents, 'mauve')
    $status = Add-Control Label 12 212 376 36 "Found $($installed.Count) theme(s). Colors apply to all of them."
    $progress = Add-Control ProgressBar 12 252 376 14 ''
    $script:busy = $false

    function Set-Busy([bool]$on) {
        $script:busy = $on
        $form.UseWaitCursor = $on
        foreach ($c in $form.Controls) { if ($c -is [Windows.Forms.Button]) { $c.Enabled = -not $on } }
    }

    function Use-Accent([int]$i) {
        if ($script:busy) { return }
        $script:index = $i
        $name = $Accents[$i]
        Set-Busy $true
        try {
            $dirs = @(Get-Installed)
            $progress.Maximum = [math]::Max(1, $dirs.Count)
            $progress.Value = 0
            foreach ($d in $dirs) {
                $status.Text = "Applying $name... please wait ($($progress.Value + 1) of $($dirs.Count))`n$($d.Name)"
                [Windows.Forms.Application]::DoEvents()   # repaint so the window does not look frozen
                Set-ThemeAccent $d.FullName $name
                $progress.Value++
                [Windows.Forms.Application]::DoEvents()
            }
            $status.Text = "Done! Current accent: $name`nIf something did not change, restart Lazy Nezumi Pro."
        } catch {
            $status.Text = "Could not apply ${name}: $($_.Exception.Message)"
        } finally { Set-Busy $false }
    }

    for ($i = 0; $i -lt $Accents.Count; $i++) {
        $name = $Accents[$i]
        $b = Add-Control Button (12 + 76 * ($i % 5)) (52 + 52 * [math]::Floor($i / 5)) 72 46 $name
        $rgb = ConvertFrom-Hex $Palette['mocha'][$name]
        $b.BackColor = [Drawing.Color]::FromArgb($rgb[0], $rgb[1], $rgb[2])
        $b.ForeColor = [Drawing.Color]::FromArgb(17, 17, 27)
        $b.FlatStyle = 'Flat'
        $b.Font = New-Object Drawing.Font('Segoe UI', 8)
        $b.Tag = $i
        $b.Add_Click({ Use-Accent $this.Tag })
    }
    (Add-Control Button 12 278 182 30 'Reset to mauve').Add_Click({ Use-Accent ([array]::IndexOf($Accents, 'mauve')) })
    (Add-Control Button 206 278 182 30 'Exit').Add_Click({ $form.Close() })
    Add-Control Label 12 318 376 20 'Changing colors may take a bit. Please wait.' | Out-Null
    # do not close halfway through a change
    $form.Add_FormClosing({ if ($script:busy) { $_.Cancel = $true } })
    [void]$form.ShowDialog()
} catch {
    Show-Message "Something went wrong:`n$($_.Exception.Message)" | Out-Null
}
