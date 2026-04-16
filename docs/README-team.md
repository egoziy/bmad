# BMAD Method — מדריך לצוות Goldbond

## מה זה BMAD?

BMAD (Build More Architect Dreams) הוא framework שמוסיף ל-Claude Code סט של **agents מתמחים** — כל agent הוא מומחה בתחומו ומכיר את הסביבה של Goldbond.

במקום לדבר עם Claude כ"עוזר כללי", אתה מפעיל agent ממוקד שיודע מה הוא עושה.

---

## התקנה בפרויקט חדש

### דרישות מקדימות
- Node.js v20 ומעלה — [הורדה מכאן](https://nodejs.org)
- Claude Code מותקן ועובד

### הרצת הסקריפט (Windows)

פתח PowerShell בתוך תיקיית הפרויקט שלך:

```powershell
# נווט לתיקיית goldbond-bmad (ה-repo המשותף)
cd \\server\goldbond-bmad    # או הנתיב שבו שמרתם את ה-repo

# הרץ את הסקריפט עם נתיב הפרויקט שלך
.\scripts\install-bmad.ps1 -ProjectDir "C:\Projects\my-project"
```

אחרי ההתקנה — commit את ה-BMAD לתוך ה-repo של הפרויקט:

```bash
git add _bmad/ _bmad-output/
git commit -m "chore: add BMAD Method"
```

מעכשיו כל אחד בצוות שמושך את ה-repo מקבל את ה-BMAD אוטומטית. ✓

---

## שימוש ב-Claude Code

פתח את תיקיית הפרויקט ב-Claude Code, ואז פשוט כתוב את שם ה-agent:

| מה אתה רוצה | מה לכתוב |
|---|---|
| עזרה — מה לעשות עכשיו? | `bmad-help` |
| הגדרת דרישות / PRD | `@bmm-pm` |
| תכנון ארכיטקטורה | `@bmm-architect` |
| כתיבת קוד | `@bmm-dev` |
| בדיקות QA | `@bmm-qa` |
| לא יודע איזה agent? | `@bmad-master` |

---

## Agents זמינים

### `@bmad-master` — ה-coordinator
מנווט אותך בין ה-agents השונים, מסביר מה לעשות, ומתאים את הגישה לפי גודל הפרויקט.

### `@bmm-pm` — Product Manager
- כותב PRD (מסמך דרישות מוצר)
- מגדיר stories ו-epics
- מנהל backlog
- **מכיר את הסביבה של Goldbond** — תוצאות בעברית

### `@bmm-architect` — Architect
- מתכנן ארכיטקטורה טכנית
- כותב ADR (Architecture Decision Records)
- מכיר את ה-stack: FortiGate, CrowdStrike, AWS, Qlik
- **תמיד שוקל היבטי אבטחה**

### `@bmm-dev` — Developer
- כותב קוד לפי ה-stories וה-architecture
- מכיר את הסביבה: Python, PowerShell, Windows, Qlik
- יוצר דוחות בעברית RTL

### `@bmm-qa` — QA
- כותב test plans ו-test cases
- מזהה edge cases
- כותב בדיקות אוטומטיות

---

## תזרים עבודה מומלץ

```
bmad-help               ← התחל כאן אם לא בטוח
    ↓
@bmm-pm                 ← הגדר מה רוצים לבנות (PRD)
    ↓
@bmm-architect          ← תכנן איך לבנות (Architecture)
    ↓
@bmm-dev                ← בנה (קוד)
    ↓
@bmm-qa                 ← בדוק (Tests)
```

לפרויקטים קטנים (bug fixes, scripts קצרים) — אפשר לדלג ישר ל-`@bmm-dev`.

---

## עדכון BMAD

כשיוצא גרסה חדשה של BMAD, עדכן אותה בפרויקט:

```powershell
.\scripts\install-bmad.ps1 -ProjectDir "C:\Projects\my-project"
# הסקריפט מזהה קיומת BMAD ומציע Quick Update
```

אחרי העדכון — commit שוב לגיט.

---

## שאלות נפוצות

**ש: האם ה-agents זוכרים את הפרויקט שלי?**  
ת: כן — בזמן שיחה. Claude Code שומר context בתוך הסשן. בין סשנים שונים, ה-BMAD files בתיקייה `_bmad/` מספקים את ה-context הקבוע.

**ש: אפשר לשנות את ה-agent?**  
ת: כן — ערוך את קבצי ה-`.customize.yaml` ב-`_bmad/_config/agents/` ואז הרץ quick-update.

**ש: מה זה `_bmad-output/`?**  
ת: תיקייה שה-agents כותבים אליה — PRDs, ארכיטקטורה, test plans. commit גם אותה.

**ש: איך מפעילים party mode (כמה agents ביחד)?**  
ת: כתוב `@bmad-master` ובקש "party mode" — תקבל שיחה עם כמה personas במקביל.

---

## תמיכה ועדכונים

- דוקומנטציה רשמית: [docs.bmad-method.org](https://docs.bmad-method.org)
- GitHub: [github.com/bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD)
- בעיות עם ה-customizations של Goldbond — פנה ל-Yaniv
