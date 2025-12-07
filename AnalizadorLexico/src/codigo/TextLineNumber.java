/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package codigo;

/**
 *
 * @author betoc
 */
import java.awt.*;
import java.beans.PropertyChangeEvent;
import java.beans.PropertyChangeListener;
import javax.swing.*;
import javax.swing.border.Border;
import javax.swing.event.*;
import javax.swing.text.*;

public class TextLineNumber extends JPanel implements CaretListener, DocumentListener, PropertyChangeListener {

    private static final long serialVersionUID = 1L;
    public final static float LEFT = 0.0f;
    private final JTextComponent component;
    private int borderGap = 5;
    private Color currentLineForeground = Color.RED;
    private float digitAlignment = 1.0f;
    private int minimumDisplayDigits = 3;

    public TextLineNumber(JTextComponent component) {
        this.component = component;

        setFont(component.getFont());
        setBorderGap(5);
        component.getDocument().addDocumentListener(this);
        component.addCaretListener(this);
        component.addPropertyChangeListener("font", this);
    }

    public void setBorderGap(int borderGap) {
        this.borderGap = borderGap;
        Border inner = BorderFactory.createEmptyBorder(0, borderGap, 0, borderGap);
        setBorder(BorderFactory.createCompoundBorder(null, inner));
        lastDigits = 0;
        repaint();
    }

    private int lastDigits;
    private int lastHeight;

    @Override
    public Dimension getPreferredSize() {
        int lines = component.getDocument().getDefaultRootElement().getElementCount();
        int digits = Math.max(Integer.toString(lines).length(), minimumDisplayDigits);

        if (lastDigits != digits) {
            lastDigits = digits;
        }

        int width = component.getFontMetrics(component.getFont()).charWidth('0') * digits;
        int height = component.getPreferredSize().height;

        return new Dimension(width + borderGap * 2, height);
    }

    @Override
    protected void paintComponent(Graphics g) {
        super.paintComponent(g);

        FontMetrics fm = component.getFontMetrics(component.getFont());
        Insets insets = component.getInsets();
        int availableWidth = getSize().width - insets.left - insets.right;

        int rowHeight = fm.getHeight();
        int ascent = fm.getAscent() + insets.top;

        int startingLine = 0;

        try {
            Rectangle viewRect = component.modelToView(component.getCaretPosition());
            if (viewRect != null) {
                startingLine = (viewRect.y / rowHeight);
            }
        } catch (Exception e) {}

        int lineCount = component.getDocument().getDefaultRootElement().getElementCount();

        for (int i = 0; i < lineCount; i++) {
            String lineNumber = String.valueOf(i + 1);

            int x = insets.left + availableWidth - fm.stringWidth(lineNumber);
            int y = ascent + rowHeight * i;

            g.setColor(i == startingLine ? currentLineForeground : getForeground());
            g.drawString(lineNumber, x, y);
        }
    }

    @Override
    public void caretUpdate(CaretEvent e) {
        repaint();
    }

    @Override
    public void insertUpdate(DocumentEvent e) {
        repaint();
    }

    @Override
    public void removeUpdate(DocumentEvent e) {
        repaint();
    }

    @Override
    public void changedUpdate(DocumentEvent e) {
        repaint();
    }

    @Override
    public void propertyChange(PropertyChangeEvent evt) {
        repaint();
    }
}
