# Simple Stopwatch Easy to Use

A stopwatch and countdown timer for WordPress, available as a Gutenberg block or a shortcode. No jQuery.

[**Get it on WordPress.org**](https://wordpress.org/plugins/simple-stopwatch-easy-to-use/)

![Stopwatch with lap times](assets/images/screenshot-1.png)

## Features

- Stopwatch and countdown modes
- Lap times, with export to a text file
- Optional milliseconds and sound
- Optional saved time after a page reload
- Several independent timers on one page

## Usage

Add the **Simple Stopwatch** block, or use the shortcode:

```
[simple_stopwatch mode="countdown" from="00:10:00" color="#25D366" sound="yes"]
```

| Option | Values | Default |
|---|---|---|
| `mode` | `stopwatch`, `countdown` | `stopwatch` |
| `from` | `HH:MM:SS`, countdown only | `00:05:00` |
| `color` | Hex color | `#2271b1` |
| `size` | `small`, `large` | `large` |
| `ms` | `yes`, `no` | `no` |
| `sound` | `yes`, `no` | `no` |
| `persist` | `yes`, `no` | `no` |

## Requirements

WordPress 5.0+ and PHP 7.2+

## License

GPL-2.0-or-later
